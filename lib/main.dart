import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ShopEasy',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: ProductListScreen(),
    );
  }
}

class Product {
  final String name;
  final String description;
  final double price;
  final String image;

  Product({required this.name, required this.description, required this.price, required this.image});
}

final products = [
  Product(
      name: "Wireless Headphones",
      description: "Noise-cancelling Bluetooth headphones",
      price: 2999,
      image: "https://picsum.photos/200"),
  Product(
      name: "Smartphone 64GB",
      description: "6.5-inch display, 64GB storage",
      price: 12999,
      image: "https://picsum.photos/201"),
  Product(
      name: "Sports Shoes",
      description: "Lightweight running shoes",
      price: 2499,
      image: "https://picsum.photos/202"),
];

class ProductListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('ShopEasy')),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ListTile(
            leading: Image.network(product.image, width: 60, height: 60, fit: BoxFit.cover),
            title: Text(product.name),
            subtitle: Text("₹${product.price.toStringAsFixed(2)}"),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetail(product: product)));
            },
          );
        },
      ),
    );
  }
}

class ProductDetail extends StatelessWidget {
  final Product product;
  const ProductDetail({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(product.image, height: 200),
            SizedBox(height: 16),
            Text(product.name, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text("₹${product.price.toStringAsFixed(2)}", style: TextStyle(fontSize: 18, color: Colors.blue)),
            SizedBox(height: 16),
            Text(product.description),
            Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Added to cart!')));
                },
                child: Text('Add to Cart'),
              ),
            )
          ],
        ),
      ),
    );
  }
}
