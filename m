From: "William Huebner" <wilhueb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plezy: 2.23.0 -> 2.24.0
Date: Thu, 22 Oct 2026 01:24:09 +0000
Message-ID: <577148.patch.80a698d8c0b9@nixpkgs.nixlore.dev>
In-Reply-To: <577148@nixpkgs.nixlore.dev>
References: <577148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577148/commits/80a698d8c0b9a97116be4e44d4691d82d5305906
X-GitHub-Login: wthueb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/edde746/plezy/releases/tag/2.24.0
---
 pkgs/by-name/pl/plezy/git-hashes.json   |  2 +-
 pkgs/by-name/pl/plezy/package.nix       |  6 +--
 pkgs/by-name/pl/plezy/pubspec.lock.json | 58 +++++++++++++++++++++++--
 3 files changed, 58 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pl/plezy/git-hashes.json b/pkgs/by-name/pl/plezy/git-hashes.json
index c5762a7736b0..9e3d4d445923 100644
--- a/pkgs/by-name/pl/plezy/git-hashes.json
+++ b/pkgs/by-name/pl/plezy/git-hashes.json
@@ -3,7 +3,7 @@
   "auto_updater_macos": "sha256-787cMkeT2BlfwVcy4y46XkWioNqLKJgQ/CCxQvERa+A=",
   "auto_updater_platform_interface": "sha256-787cMkeT2BlfwVcy4y46XkWioNqLKJgQ/CCxQvERa+A=",
   "auto_updater_windows": "sha256-787cMkeT2BlfwVcy4y46XkWioNqLKJgQ/CCxQvERa+A=",
-  "background_downloader": "sha256-lPoyoEJOQQJ2wqUYGda1NJ/urAeHJZjqHsoLy7ttSR8=",
+  "background_downloader": "sha256-vsvvaMCzCvnexJPHdB33a07wBRgSqhdHVVstrpNGY/4=",
   "connectivity_plus": "sha256-sVUG5/6GF0Eu47BgUCkgbGi8w1ip5o0yQS00NnNjAGs=",
   "os_media_controls": "sha256-cNNTqIVJy9Yo7IrBAbIQFngOCT6ccWnOHVti7B/5jsQ="
 }
diff --git a/pkgs/by-name/pl/plezy/package.nix b/pkgs/by-name/pl/plezy/package.nix
index 2bddd38527cc..e08efd5a1b4d 100644
--- a/pkgs/by-name/pl/plezy/package.nix
+++ b/pkgs/by-name/pl/plezy/package.nix
@@ -24,13 +24,13 @@
 }:
 let
   pname = "plezy";
-  version = "2.23.0";
+  version = "2.24.0";
 
   src = fetchFromGitHub {
     owner = "edde746";
     repo = "plezy";
     tag = version;
-    hash = "sha256-SpVpEWJL1v3HbArU995GTsdOPBbxuPTVxEZ9/4Sud+o=";
+    hash = "sha256-yJoeQpOci40R2gt/KAqQaQ63PhzzRo0l9P3M7bjcx6U=";
   };
 
   simdutf = fetchurl {
@@ -141,7 +141,7 @@ let
 
     src = fetchurl {
       url = "https://github.com/edde746/plezy/releases/download/${version}/plezy-macos.dmg";
-      hash = "sha256-6s3PZZ4jbD4oVY/KkSsj4HBIbl9vxEeJ8o6gSbXojpQ=";
+      hash = "sha256-k+zZ735ZspfmTIh7gjZHLwBtHx3dK6BtyT2VKCYVD/I=";
     };
 
     nativeBuildInputs = [
diff --git a/pkgs/by-name/pl/plezy/pubspec.lock.json b/pkgs/by-name/pl/plezy/pubspec.lock.json
index e4604572d5a5..8abe9ff77b76 100644
--- a/pkgs/by-name/pl/plezy/pubspec.lock.json
+++ b/pkgs/by-name/pl/plezy/pubspec.lock.json
@@ -128,8 +128,8 @@
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "ebdf69a7bdd03d410bfdfc700add08eed0de161d",
-        "resolved-ref": "ebdf69a7bdd03d410bfdfc700add08eed0de161d",
+        "ref": "7c341be73df8a6a5ddccb06124807ac250a32bc1",
+        "resolved-ref": "7c341be73df8a6a5ddccb06124807ac250a32bc1",
         "url": "https://github.com/edde746/background_downloader"
       },
       "source": "git",
@@ -553,7 +553,7 @@
       "version": "6.0.0"
     },
     "flutter_localizations": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": "flutter",
       "source": "sdk",
       "version": "0.0.0"
@@ -690,6 +690,46 @@
       "source": "hosted",
       "version": "4.1.2"
     },
+    "in_app_purchase": {
+      "dependency": "direct main",
+      "description": {
+        "name": "in_app_purchase",
+        "sha256": "d8317ec2ed6fe33199957d67ee67e08a4fd4871ef93b91d7611d8ee560892afc",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.3.1"
+    },
+    "in_app_purchase_android": {
+      "dependency": "direct main",
+      "description": {
+        "name": "in_app_purchase_android",
+        "sha256": "eac857f7408769a68194be99ceb233ad4e3599e55ccd6422afaf0c7fd5066738",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.5.4"
+    },
+    "in_app_purchase_platform_interface": {
+      "dependency": "direct main",
+      "description": {
+        "name": "in_app_purchase_platform_interface",
+        "sha256": "0b0076cac8ce4fa7048f01e76af8b123aeb6a7c4e0dea2a5206d6664454f3e36",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.4.1"
+    },
+    "in_app_purchase_storekit": {
+      "dependency": "direct main",
+      "description": {
+        "name": "in_app_purchase_storekit",
+        "sha256": "21af88fc18865a7ee4c2468b33a726101b6c034cfe79bd1a1e1d1450a6d3a3a9",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.4.13+3"
+    },
     "intl": {
       "dependency": "direct main",
       "description": {
@@ -920,6 +960,16 @@
       "source": "hosted",
       "version": "2.1.0"
     },
+    "openwatchparty": {
+      "dependency": "direct main",
+      "description": {
+        "name": "openwatchparty",
+        "sha256": "e5c19699e6fdf607c5f01c6fa970bedbc824ffcd87a12d29f7c0f522706a29ef",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.0"
+    },
     "os_media_controls": {
       "dependency": "direct main",
       "description": {
@@ -1744,7 +1794,7 @@
       "version": "1.1.1"
     },
     "web_socket": {
-      "dependency": "transitive",
+      "dependency": "direct dev",
       "description": {
         "name": "web_socket",
         "sha256": "34d64019aa8e36bf9842ac014bb5d2f5586ca73df5e4d9bf5c936975cae6982c",
