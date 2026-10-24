From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.309 -> 2.1.310
Date: Sat, 24 Oct 2026 08:18:43 +0000
Message-ID: <578205.patch.49c583f62401@nixpkgs.nixlore.dev>
In-Reply-To: <578205@nixpkgs.nixlore.dev>
References: <578205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578205/commits/49c583f624013e2fdc77c269c0f2fd4ae5777138
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 47 +++++++++----------
 1 file changed, 23 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index 9976710ad397..49968b020ca0 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,61 +1,60 @@
 {
-  "version": "2.1.309",
+  "version": "2.1.310",
   "manifestSignatureEnforcement": "flag",
-  "commit": "1ce7e4ff2da8d4b0f5c15b291e4a9b54716970c2",
-  "buildDate": "2026-10-22T19:34:30Z",
+  "commit": "0d2056ecf42d9452a8cd8e054600024e7c557add",
+  "buildDate": "2026-10-23T20:15:35Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "614eb35bb650dee9cfa4a7821a60d5eab75fbcabe2c1b8aa408d2e93f06c1370",
-      "size": 93159896,
+      "checksum": "0252ecc7c918fccc5a68d6f25a80c4579c4cf99fad8b315228236c2ee9c3f4af",
+      "size": 92705677,
       "bundle": {
-        "checksum": "5af865b9901c3f7512d85aa78571966834c943e3143f1b82ef4d33ed89b7f0ba",
-        "size": 93151388
+        "checksum": "1c80fdf086c7cc9d88430c466dfd9259fcfcc1a1824ddf11ea0803767c464891",
+        "size": 92707820
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "7426a8b80fe213e90b8e58682a54668aa7efe838939c9b2cab8d6089ab13befb",
-      "size": 98568120,
+      "checksum": "7c82300870d0b0eb565922f6e12bf7ebc0a1e3a35ebb61af55aab883af62d680",
+      "size": 98096628,
       "bundle": {
-        "checksum": "300ae7409767b5bf31c77b466987278ee4493cfc82099ef4ad89841f7bfc71d4",
-        "size": 98585917
+        "checksum": "c119f31f16e4e8380028a5516809d5f9041251af395a4a827b96238ca98e8b43",
+        "size": 98116332
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "a2f75e390c4afc3c610db69e7ff2587327f135f161cad5f088c2d0de6e5a9441",
-      "size": 102438847
+      "checksum": "ad34932dfad2bd67c328b9358acaac7c998e8113dc065dd328958b984a73fe27",
+      "size": 102027606
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "e52289b95def16148c8d0a48b1ccc0d357429e73473a9a20ac0638fb7460a59b",
-      "size": 103411745
+      "checksum": "9314f28f679546a97813f2914c4fb60a190801ef782805f47bf197317cc4ffd2",
+      "size": 102993457
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "0a94b79920b85f8284d09d73ac8536434e37576924b7c4c6a38fce7d378417c7",
-      "size": 100788523
+      "checksum": "f4dc063aae358589c4b58027a5a2e0d8bdccde16109af11407301a50bb349281",
+      "size": 100369361
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "16c3f12d7c34922ca04a991244ec10645f6fbd4da809eb79f5f86bc8e660f1f1",
-      "size": 101827875
+      "checksum": "ac75639744e4185547254e3d1054089d6a78747b4b838783f3b758ca369c77f1",
+      "size": 101393542
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "9078b9c1d466965d3faee8d13128f03d79b61794fb2130255ca1f5eab84e602c",
-      "size": 106715810
+      "checksum": "f37a98ecff44e2605a30985bff7ba7c7a87bd936539eb3681a97b0c9794180a8",
+      "size": 106282873
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "1bfeb992f9659ef84307012c5da5735cdf05da6a81ced1bea60dbddae67ecdad",
-      "size": 101912543
+      "checksum": "691b41c2a6e91f094dbc501421eeb2a6c667ca98632894814c609ed1886c6b57",
+      "size": 101465393
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.276",
       "0.3.277",
       "0.3.278",
       "0.3.280",
