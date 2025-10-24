import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Widget Kombinasi Lokal',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const Scaffold(body: SafeArea(child: WidgetKombinasi())),
    );
  }
}

class WidgetKombinasi extends StatelessWidget {
  const WidgetKombinasi({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Bagian Gambar dan Teks (Row)
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'assets/images/pemandangan.jpg',
                  width: 300,
                  height: 300,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 16),
              // Kolom untuk teks dan icon
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Wisata Alam Indah',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Nikmati keindahan alam dengan udara segar dan pemandangan menakjubkan.',
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.favorite, color: Colors.red),
            ],
          ),

          const SizedBox(height: 20),

          // Baris Tombol Aksi
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.map),
                label: const Text("Lihat Peta"),
              ),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.share),
                label: const Text("Bagikan"),
              ),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.info),
                label: const Text("Detail"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
