From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kazumi: 1.7.8 -> 1.8.4
Date: Thu, 18 Sep 2025 23:21:18 +0000
Message-ID: <444162.patch.51d178588a4f@nixpkgs.nixlore.dev>
In-Reply-To: <444162@nixpkgs.nixlore.dev>
References: <444162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444162/commits/51d178588a4f74315fffa592e3b237597d37b231
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kazumi/gitHashes.json    | 18 ++++----
 pkgs/by-name/ka/kazumi/package.nix       |  4 +-
 pkgs/by-name/ka/kazumi/pubspec.lock.json | 52 ++++++++++++------------
 3 files changed, 37 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/ka/kazumi/gitHashes.json b/pkgs/by-name/ka/kazumi/gitHashes.json
index 8bd6c1ed1720..86b1353b07cd 100644
--- a/pkgs/by-name/ka/kazumi/gitHashes.json
+++ b/pkgs/by-name/ka/kazumi/gitHashes.json
@@ -1,12 +1,12 @@
 {
   "desktop_webview_window": "sha256-l5n57iKLgsH4TaBYRaTDEPznzljI0jfOGcvxyYcIW6M=",
-  "media_kit": "sha256-N6QoktM8u9NYF8MAXLsxM9RlV8nICM4NbnmABHTRkZg=",
-  "media_kit_libs_android_video": "sha256-N6QoktM8u9NYF8MAXLsxM9RlV8nICM4NbnmABHTRkZg=",
-  "media_kit_libs_ios_video": "sha256-N6QoktM8u9NYF8MAXLsxM9RlV8nICM4NbnmABHTRkZg=",
-  "media_kit_libs_linux": "sha256-N6QoktM8u9NYF8MAXLsxM9RlV8nICM4NbnmABHTRkZg=",
-  "media_kit_libs_macos_video": "sha256-N6QoktM8u9NYF8MAXLsxM9RlV8nICM4NbnmABHTRkZg=",
-  "media_kit_libs_video": "sha256-N6QoktM8u9NYF8MAXLsxM9RlV8nICM4NbnmABHTRkZg=",
-  "media_kit_libs_windows_video": "sha256-N6QoktM8u9NYF8MAXLsxM9RlV8nICM4NbnmABHTRkZg=",
-  "media_kit_video": "sha256-N6QoktM8u9NYF8MAXLsxM9RlV8nICM4NbnmABHTRkZg=",
-  "webview_windows": "sha256-9oWTvEoFeF7djEVA3PSM72rOmOMUhV8ZYuV6+RreNzE="
+  "media_kit": "sha256-Z/VqTp3ch1G8TvTw0lxhaGN8peK0X2kulPgPFvjWjt8=",
+  "media_kit_libs_android_video": "sha256-Z/VqTp3ch1G8TvTw0lxhaGN8peK0X2kulPgPFvjWjt8=",
+  "media_kit_libs_ios_video": "sha256-Z/VqTp3ch1G8TvTw0lxhaGN8peK0X2kulPgPFvjWjt8=",
+  "media_kit_libs_linux": "sha256-Z/VqTp3ch1G8TvTw0lxhaGN8peK0X2kulPgPFvjWjt8=",
+  "media_kit_libs_macos_video": "sha256-Z/VqTp3ch1G8TvTw0lxhaGN8peK0X2kulPgPFvjWjt8=",
+  "media_kit_libs_video": "sha256-Z/VqTp3ch1G8TvTw0lxhaGN8peK0X2kulPgPFvjWjt8=",
+  "media_kit_libs_windows_video": "sha256-Z/VqTp3ch1G8TvTw0lxhaGN8peK0X2kulPgPFvjWjt8=",
+  "media_kit_video": "sha256-Z/VqTp3ch1G8TvTw0lxhaGN8peK0X2kulPgPFvjWjt8=",
+  "webview_windows": "sha256-4QUctMjeu4fPPJz4X37ZpPn4aHrPuctX0U+wSufQGsQ="
 }
diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index eac537c20731..e1e6162582bd 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -17,13 +17,13 @@
 }:
 
 let
-  version = "1.7.8";
+  version = "1.8.4";
 
   src = fetchFromGitHub {
     owner = "Predidit";
     repo = "Kazumi";
     tag = version;
-    hash = "sha256-EHrTI+jy8ryvGwLUJNVbYlinKsBxh12zboHqpiGuRk0=";
+    hash = "sha256-Porwr8lrw8jRfpCF2vyWvk+CpO2rWmnBftoV42OCqCY=";
   };
 in
 flutter335.buildFlutterApplication {
diff --git a/pkgs/by-name/ka/kazumi/pubspec.lock.json b/pkgs/by-name/ka/kazumi/pubspec.lock.json
index adde10461b70..723fc6bce211 100644
--- a/pkgs/by-name/ka/kazumi/pubspec.lock.json
+++ b/pkgs/by-name/ka/kazumi/pubspec.lock.json
@@ -969,8 +969,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit",
-        "ref": "ad84c59faa2b871926cb31516bdeec65d7676884",
-        "resolved-ref": "ad84c59faa2b871926cb31516bdeec65d7676884",
+        "ref": "56469d210b66828d8e4c7938d0d9d864f1beeea4",
+        "resolved-ref": "56469d210b66828d8e4c7938d0d9d864f1beeea4",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -980,8 +980,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/android/media_kit_libs_android_video",
-        "ref": "ad84c59faa2b871926cb31516bdeec65d7676884",
-        "resolved-ref": "ad84c59faa2b871926cb31516bdeec65d7676884",
+        "ref": "56469d210b66828d8e4c7938d0d9d864f1beeea4",
+        "resolved-ref": "56469d210b66828d8e4c7938d0d9d864f1beeea4",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -991,8 +991,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/ios/media_kit_libs_ios_video",
-        "ref": "ad84c59faa2b871926cb31516bdeec65d7676884",
-        "resolved-ref": "ad84c59faa2b871926cb31516bdeec65d7676884",
+        "ref": "56469d210b66828d8e4c7938d0d9d864f1beeea4",
+        "resolved-ref": "56469d210b66828d8e4c7938d0d9d864f1beeea4",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1002,8 +1002,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/linux/media_kit_libs_linux",
-        "ref": "ad84c59faa2b871926cb31516bdeec65d7676884",
-        "resolved-ref": "ad84c59faa2b871926cb31516bdeec65d7676884",
+        "ref": "56469d210b66828d8e4c7938d0d9d864f1beeea4",
+        "resolved-ref": "56469d210b66828d8e4c7938d0d9d864f1beeea4",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1013,8 +1013,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/macos/media_kit_libs_macos_video",
-        "ref": "ad84c59faa2b871926cb31516bdeec65d7676884",
-        "resolved-ref": "ad84c59faa2b871926cb31516bdeec65d7676884",
+        "ref": "56469d210b66828d8e4c7938d0d9d864f1beeea4",
+        "resolved-ref": "56469d210b66828d8e4c7938d0d9d864f1beeea4",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1024,8 +1024,8 @@
       "dependency": "direct main",
       "description": {
         "path": "libs/universal/media_kit_libs_video",
-        "ref": "ad84c59faa2b871926cb31516bdeec65d7676884",
-        "resolved-ref": "ad84c59faa2b871926cb31516bdeec65d7676884",
+        "ref": "56469d210b66828d8e4c7938d0d9d864f1beeea4",
+        "resolved-ref": "56469d210b66828d8e4c7938d0d9d864f1beeea4",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1035,8 +1035,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/windows/media_kit_libs_windows_video",
-        "ref": "ad84c59faa2b871926cb31516bdeec65d7676884",
-        "resolved-ref": "ad84c59faa2b871926cb31516bdeec65d7676884",
+        "ref": "56469d210b66828d8e4c7938d0d9d864f1beeea4",
+        "resolved-ref": "56469d210b66828d8e4c7938d0d9d864f1beeea4",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1046,8 +1046,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit_video",
-        "ref": "ad84c59faa2b871926cb31516bdeec65d7676884",
-        "resolved-ref": "ad84c59faa2b871926cb31516bdeec65d7676884",
+        "ref": "56469d210b66828d8e4c7938d0d9d864f1beeea4",
+        "resolved-ref": "56469d210b66828d8e4c7938d0d9d864f1beeea4",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1417,11 +1417,11 @@
       "dependency": "transitive",
       "description": {
         "name": "screen_brightness_android",
-        "sha256": "fb5fa43cb89d0c9b8534556c427db1e97e46594ac5d66ebdcf16063b773d54ed",
+        "sha256": "d34f5321abd03bc3474f4c381f53d189117eba0b039eac1916aa92cca5fd0a96",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.2"
+      "version": "2.1.3"
     },
     "screen_brightness_ios": {
       "dependency": "transitive",
@@ -2013,21 +2013,21 @@
       "dependency": "transitive",
       "description": {
         "name": "volume_controller",
-        "sha256": "c71d4c62631305df63b72da79089e078af2659649301807fa746088f365cb48e",
+        "sha256": "d75039e69c0d90e7810bfd47e3eedf29ff8543ea7a10392792e81f9bded7edf5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.8"
+      "version": "3.4.0"
     },
     "wakelock_plus": {
       "dependency": "transitive",
       "description": {
         "name": "wakelock_plus",
-        "sha256": "a474e314c3e8fb5adef1f9ae2d247e57467ad557fa7483a2b895bc1b421c5678",
+        "sha256": "61713aa82b7f85c21c9f4cd0a148abd75f38a74ec645fcb1e446f882c82fd09b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.2"
+      "version": "1.3.3"
     },
     "wakelock_plus_platform_interface": {
       "dependency": "transitive",
@@ -2134,7 +2134,7 @@
       "description": {
         "path": ".",
         "ref": "main",
-        "resolved-ref": "a32d483f4416628f1f6630592c0633f1f7c1d625",
+        "resolved-ref": "0ce605b21d2389b1d35d86d052b756aab2fdb9e7",
         "url": "https://github.com/Predidit/flutter-webview-windows.git"
       },
       "source": "git",
@@ -2164,11 +2164,11 @@
       "dependency": "direct main",
       "description": {
         "name": "window_manager",
-        "sha256": "732896e1416297c63c9e3fb95aea72d0355f61390263982a47fd519169dc5059",
+        "sha256": "7eb6d6c4164ec08e1bf978d6e733f3cebe792e2a23fb07cbca25c2872bfdbdcd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.4.3"
+      "version": "0.5.1"
     },
     "xdg_directories": {
       "dependency": "transitive",
@@ -2223,6 +2223,6 @@
   },
   "sdks": {
     "dart": ">=3.8.0 <4.0.0",
-    "flutter": ">=3.35.3"
+    "flutter": ">=3.35.5"
   }
 }
