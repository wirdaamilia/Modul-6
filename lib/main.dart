import 'package:flutter/material.dart';
import 'dart:convert';               // untuk JSON
import 'package:http/http.dart' as http;  // untuk request API

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daftar Game',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Daftar Game - FreeToGame API'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // List untuk menyimpan data game
  List dataGame = [];

  @override
  void initState() {
    super.initState();
    _ambilData(); // panggil fungsi ambil data saat aplikasi mulai
  }

  // Fungsi ambil data game dari API FreeToGame
  Future _ambilData() async {
    try {
      final response = await http.get(
        Uri.parse('https://www.freetogame.com/api/games'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          dataGame = data.take(20).toList(); // simpan 20 data pertama
        });
      } else {
        throw Exception('Gagal load data dari API');
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: Text(widget.title),
      ),
      body: dataGame.isEmpty
          ? const Center(child: CircularProgressIndicator()) // loading
          : ListView.builder(
              itemCount: dataGame.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Image.network(
                    dataGame[index]['thumbnail'] ??
                        'https://via.placeholder.com/150',
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                  title: Text(dataGame[index]['title'] ?? 'Tidak ada judul'),
                  subtitle:
                      Text(dataGame[index]['genre'] ?? 'Tidak ada genre'),
                );
              },
            ),
    );
  }
}

