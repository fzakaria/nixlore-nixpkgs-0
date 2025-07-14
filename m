From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopeed: 1.7.0 -> 1.7.1
Date: Mon, 14 Jul 2025 11:51:09 +0000
Message-ID: <425072.patch.39935cb27b2a@nixpkgs.nixlore.dev>
In-Reply-To: <425072@nixpkgs.nixlore.dev>
References: <425072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425072/commits/39935cb27b2a8b904bed7562c7ff71de92c6eeed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopeed/package.nix       |  4 +-
 pkgs/by-name/go/gopeed/pubspec.lock.json | 50 ++++++++++++++++++++++++
 2 files changed, 52 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gopeed/package.nix b/pkgs/by-name/go/gopeed/package.nix
index 0555e1bbaa2c..febaff39719f 100644
--- a/pkgs/by-name/go/gopeed/package.nix
+++ b/pkgs/by-name/go/gopeed/package.nix
@@ -8,13 +8,13 @@
 }:
 
 let
-  version = "1.7.0";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner = "GopeedLab";
     repo = "gopeed";
     tag = "v${version}";
-    hash = "sha256-9xAArQhf1lAWL6mbx6wuGY3xhKAMigpWFrX8P6/olMY=";
+    hash = "sha256-lfTZN3csxMQGMxf0kfl1hkC47T5XT0sSKIwIMwmS9CQ=";
   };
 
   metaCommon = {
diff --git a/pkgs/by-name/go/gopeed/pubspec.lock.json b/pkgs/by-name/go/gopeed/pubspec.lock.json
index 1c46402df193..d30c58b50008 100644
--- a/pkgs/by-name/go/gopeed/pubspec.lock.json
+++ b/pkgs/by-name/go/gopeed/pubspec.lock.json
@@ -901,6 +901,56 @@
       "source": "hosted",
       "version": "2.0.0"
     },
+    "open_dir": {
+      "dependency": "direct main",
+      "description": {
+        "name": "open_dir",
+        "sha256": "a4884b00e5e5795a9b4b3d582ac6a66e9196795ed760dbc3c63b4837c70c5901",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.0.2+1"
+    },
+    "open_dir_linux": {
+      "dependency": "transitive",
+      "description": {
+        "name": "open_dir_linux",
+        "sha256": "566cd9e02403971be06af35e1abc8057a4f3f98888c1226042e96a2af333b8bc",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.0.2+1"
+    },
+    "open_dir_macos": {
+      "dependency": "transitive",
+      "description": {
+        "name": "open_dir_macos",
+        "sha256": "51fdc8c3a06c9d571b599b5901045ada23d1440b24c3052c0a66cf3ee4ac901b",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.0.2"
+    },
+    "open_dir_platform_interface": {
+      "dependency": "transitive",
+      "description": {
+        "name": "open_dir_platform_interface",
+        "sha256": "ca189abb02d8e3320f9b2493b6d58e3a33f393d5eb4ccbbef02e0bc0fd393872",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.0.2"
+    },
+    "open_dir_windows": {
+      "dependency": "transitive",
+      "description": {
+        "name": "open_dir_windows",
+        "sha256": "ec48df32ce61adb6f6cede0330d13b0d89714d2ee2df198f32ecd520e3a5d250",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.0.2+1"
+    },
     "open_filex": {
       "dependency": "direct main",
       "description": {
