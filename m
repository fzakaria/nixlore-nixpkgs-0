From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kazumi: 2.4.2 -> 2.4.4
Date: Sun, 15 Nov 2026 20:21:47 +0000
Message-ID: <588732.patch.0bf96b8cf70d@nixpkgs.nixlore.dev>
In-Reply-To: <588732@nixpkgs.nixlore.dev>
References: <588732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588732/commits/0bf96b8cf70df27afefd4d3a2dd39b15b1c8ed21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kazumi/git-hashes.json   |  4 +-
 pkgs/by-name/ka/kazumi/package.nix       |  4 +-
 pkgs/by-name/ka/kazumi/pubspec.lock.json | 54 ++++++++++++++----------
 3 files changed, 36 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/ka/kazumi/git-hashes.json b/pkgs/by-name/ka/kazumi/git-hashes.json
index ca461b4500ac..7ee8bac92d42 100644
--- a/pkgs/by-name/ka/kazumi/git-hashes.json
+++ b/pkgs/by-name/ka/kazumi/git-hashes.json
@@ -2,7 +2,7 @@
   "audio_service_mpris": "sha256-IVv1ioBpiK0VbnOFqnc9NbNn3Z+l9VN2clpCQjckBRo=",
   "audio_service_win": "sha256-OZq2waTr0WLJ6uki/VLdUBdDdui25PvXnMNFohs7gjs=",
   "desktop_webview_window": "sha256-KWON5aTPlVVrLidmnfpV+syWPYEngChOvkN7miIFjvE=",
-  "media_kit": "sha256-6XyAyXlxHDLPBNMNgmA30s06w8QrOj/eddtsIsqw5MI=",
-  "media_kit_video": "sha256-6XyAyXlxHDLPBNMNgmA30s06w8QrOj/eddtsIsqw5MI=",
+  "media_kit": "sha256-WA0Jw5B3ryx9a2YMw3i7elY7ULKr3qxrC0g0HUup+M0=",
+  "media_kit_video": "sha256-WA0Jw5B3ryx9a2YMw3i7elY7ULKr3qxrC0g0HUup+M0=",
   "webview_windows": "sha256-BCj9yXUN/qkfmIK4o1VX+vErT3ckfUcxxR0AtTq9lwI="
 }
diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index 4c7f070a507f..2f876aab76b0 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -25,13 +25,13 @@
 }:
 
 let
-  version = "2.4.2";
+  version = "2.4.4";
 
   src = fetchFromGitHub {
     owner = "Predidit";
     repo = "Kazumi";
     tag = version;
-    hash = "sha256-XummzXmaTp+0psOtUTwrEnbwPYKtRXtbVneQpNtn9Js=";
+    hash = "sha256-ipmUwW3o7TakkbFGqVUQmP9koCUiIedYu/hNtxKFjs8=";
   };
 
   echDeps = lib.importJSON ./ech-http-deps.json;
diff --git a/pkgs/by-name/ka/kazumi/pubspec.lock.json b/pkgs/by-name/ka/kazumi/pubspec.lock.json
index 04f3b21c1a7f..15729f6e9e61 100644
--- a/pkgs/by-name/ka/kazumi/pubspec.lock.json
+++ b/pkgs/by-name/ka/kazumi/pubspec.lock.json
@@ -326,11 +326,11 @@
       "dependency": "transitive",
       "description": {
         "name": "clock",
-        "sha256": "fddb70d9b5277016c77a80201021d40a2247104d9f4aa7bab7157b7e3f05b84b",
+        "sha256": "e51d50bca3217c9a9fa2b41a30e4a38971133f5f9ec7a3d57bae095007f1d28e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.2"
+      "version": "1.1.3"
     },
     "code_assets": {
       "dependency": "transitive",
@@ -497,11 +497,11 @@
       "dependency": "direct main",
       "description": {
         "name": "dlna_dart",
-        "sha256": "18192521b4c744fc68451a03f4452a58965d0a0fd2a59c8384600e265c6758fe",
+        "sha256": "da607931548720331b7503f72c426fa7fbd19e9144a4778d293c16a5bc186407",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.0.9"
+      "version": "0.1.1"
     },
     "dynamic_color": {
       "dependency": "direct main",
@@ -517,11 +517,11 @@
       "dependency": "direct main",
       "description": {
         "name": "ech_http",
-        "sha256": "7b179bbb0cba2f517d5f8fc526e6bb98d96530e6d7a75f7057fce74652967643",
+        "sha256": "5f6cb0e9bbad24ed2b2a62ac5db40307b1f603464d6ee35d0a4a59a5f6494d63",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.3"
+      "version": "0.2.4"
     },
     "equatable": {
       "dependency": "transitive",
@@ -663,11 +663,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_displaymode",
-        "sha256": "42c5e9abd13d28ed74f701b60529d7f8416947e58256e6659c5550db719c57ef",
+        "sha256": "ecd44b1e902b0073b42ff5b55bf283f38e088270724cdbb7f7065ccf54aa60a8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.6.0"
+      "version": "0.7.0"
     },
     "flutter_foreground_task": {
       "dependency": "direct main",
@@ -825,11 +825,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_volume_controller",
-        "sha256": "78297fd48ce6330d39a11a4c1ae219a3256249f99dec34cfbe9323d2cbb5ebb9",
+        "sha256": "f9ba12aa17880c1ee3e1668f14eefbc6704e2fed90ed0b2ca97b7dee71133240",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.1"
+      "version": "2.0.2"
     },
     "flutter_web_plugins": {
       "dependency": "transitive",
@@ -1167,6 +1167,16 @@
       "source": "hosted",
       "version": "6.1.0"
     },
+    "listen": {
+      "dependency": "transitive",
+      "description": {
+        "name": "listen",
+        "sha256": "47501a08016a43fcad79252439d723f50f14f88fa7bfd8a177e0a417e5c9e1f2",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.1"
+    },
     "logger": {
       "dependency": "direct main",
       "description": {
@@ -1251,8 +1261,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit",
-        "ref": "83b7ca63772856e1ea0158916177e136f7b7b0be",
-        "resolved-ref": "83b7ca63772856e1ea0158916177e136f7b7b0be",
+        "ref": "cd75bcfe94ba45ebb6f6b940c68e072d079aee14",
+        "resolved-ref": "cd75bcfe94ba45ebb6f6b940c68e072d079aee14",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1262,8 +1272,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit_video",
-        "ref": "83b7ca63772856e1ea0158916177e136f7b7b0be",
-        "resolved-ref": "83b7ca63772856e1ea0158916177e136f7b7b0be",
+        "ref": "cd75bcfe94ba45ebb6f6b940c68e072d079aee14",
+        "resolved-ref": "cd75bcfe94ba45ebb6f6b940c68e072d079aee14",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1969,11 +1979,11 @@
       "dependency": "transitive",
       "description": {
         "name": "stack_trace",
-        "sha256": "8b27215b45d22309b5cddda1aa2b19bdfec9df0e765f2de506401c071d38d1b1",
+        "sha256": "277654b3034d17ac6f9f1cb5595db011b1d5d41e8806866db28e0abaa101c490",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.12.1"
+      "version": "1.12.2"
     },
     "stream_channel": {
       "dependency": "transitive",
@@ -2029,11 +2039,11 @@
       "dependency": "transitive",
       "description": {
         "name": "test_api",
-        "sha256": "2a122cbe059f8b610d3a5415f42e255b6c17b1f21eee1d960f31080237fb4f11",
+        "sha256": "0a10344e901e5b2e63819567951cb6a06673ed6b84f40462188ff5a0c41f371f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.12"
+      "version": "0.7.14"
     },
     "tray_manager": {
       "dependency": "direct main",
@@ -2219,11 +2229,11 @@
       "dependency": "transitive",
       "description": {
         "name": "vector_math",
-        "sha256": "f36f9f3be64c6198714492bb455c11056e33e2f85d9a0b676a48301e44fdcf47",
+        "sha256": "fa49e1674cb84acb900141714e6c6e1f9ae099827c24d141430ff6819db4e1bc",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.2"
+      "version": "2.4.4"
     },
     "version": {
       "dependency": "transitive",
@@ -2418,7 +2428,7 @@
     }
   },
   "sdks": {
-    "dart": ">=3.12.0 <4.0.0",
-    "flutter": "3.47.7"
+    "dart": ">=3.13.0-0 <4.0.0",
+    "flutter": "3.50.0"
   }
 }
