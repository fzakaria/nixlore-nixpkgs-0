From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kazumi: 1.8.8 -> 1.9.0
Date: Wed, 19 Nov 2025 18:16:17 +0000
Message-ID: <463255.patch.ec1a82c441a1@nixpkgs.nixlore.dev>
In-Reply-To: <463255@nixpkgs.nixlore.dev>
References: <463255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463255/commits/ec1a82c441a1a2c2df608b4e791f7ec01eff4bd9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kazumi/gitHashes.json    | 16 ++++-----
 pkgs/by-name/ka/kazumi/package.nix       |  4 +--
 pkgs/by-name/ka/kazumi/pubspec.lock.json | 46 ++++++++++--------------
 3 files changed, 28 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/ka/kazumi/gitHashes.json b/pkgs/by-name/ka/kazumi/gitHashes.json
index b608afe42195..c028319e7336 100644
--- a/pkgs/by-name/ka/kazumi/gitHashes.json
+++ b/pkgs/by-name/ka/kazumi/gitHashes.json
@@ -1,12 +1,12 @@
 {
   "desktop_webview_window": "sha256-l5n57iKLgsH4TaBYRaTDEPznzljI0jfOGcvxyYcIW6M=",
-  "media_kit": "sha256-DW0dvyO6liA17ji3ZMJHhwWD3B6JDTHOMfx8iuBArVw=",
-  "media_kit_libs_android_video": "sha256-DW0dvyO6liA17ji3ZMJHhwWD3B6JDTHOMfx8iuBArVw=",
-  "media_kit_libs_ios_video": "sha256-DW0dvyO6liA17ji3ZMJHhwWD3B6JDTHOMfx8iuBArVw=",
-  "media_kit_libs_linux": "sha256-DW0dvyO6liA17ji3ZMJHhwWD3B6JDTHOMfx8iuBArVw=",
-  "media_kit_libs_macos_video": "sha256-DW0dvyO6liA17ji3ZMJHhwWD3B6JDTHOMfx8iuBArVw=",
-  "media_kit_libs_video": "sha256-DW0dvyO6liA17ji3ZMJHhwWD3B6JDTHOMfx8iuBArVw=",
-  "media_kit_libs_windows_video": "sha256-DW0dvyO6liA17ji3ZMJHhwWD3B6JDTHOMfx8iuBArVw=",
-  "media_kit_video": "sha256-DW0dvyO6liA17ji3ZMJHhwWD3B6JDTHOMfx8iuBArVw=",
+  "media_kit": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
+  "media_kit_libs_android_video": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
+  "media_kit_libs_ios_video": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
+  "media_kit_libs_linux": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
+  "media_kit_libs_macos_video": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
+  "media_kit_libs_video": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
+  "media_kit_libs_windows_video": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
+  "media_kit_video": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
   "webview_windows": "sha256-6Uk4H2SYhjrs1+/27FmlWopDyM09Mc7SqFJ4syg3dDU="
 }
diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index c045cecb9ecd..e07ac3fe0ef5 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -17,13 +17,13 @@
 }:
 
 let
-  version = "1.8.8";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "Predidit";
     repo = "Kazumi";
     tag = version;
-    hash = "sha256-1Avocrqi5HkYQg+rusQJTiBhcfwnjt7uy+BSzGocc3s=";
+    hash = "sha256-KcZh8T6tf81/bAJj2ZMNynfHWGvzrwxwj0nXbXckJhY=";
   };
 in
 flutter338.buildFlutterApplication {
diff --git a/pkgs/by-name/ka/kazumi/pubspec.lock.json b/pkgs/by-name/ka/kazumi/pubspec.lock.json
index dd3f55f4136e..cd43b1a16fad 100644
--- a/pkgs/by-name/ka/kazumi/pubspec.lock.json
+++ b/pkgs/by-name/ka/kazumi/pubspec.lock.json
@@ -214,11 +214,11 @@
       "dependency": "direct main",
       "description": {
         "name": "canvas_danmaku",
-        "sha256": "98fd90f257ffe93bd6a0bd857d92f40172767fc77ffb48b2379ac692e62150eb",
+        "sha256": "59018315feefe497dd6b5a5c8059a1c40a4849b985f273704acc2faf20cd0d98",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.7"
+      "version": "0.3.1"
     },
     "card_settings_ui": {
       "dependency": "direct main",
@@ -969,8 +969,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit",
-        "ref": "263aae1413fc5afad9cc5198a0d3e172cc24e418",
-        "resolved-ref": "263aae1413fc5afad9cc5198a0d3e172cc24e418",
+        "ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
+        "resolved-ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -980,8 +980,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/android/media_kit_libs_android_video",
-        "ref": "263aae1413fc5afad9cc5198a0d3e172cc24e418",
-        "resolved-ref": "263aae1413fc5afad9cc5198a0d3e172cc24e418",
+        "ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
+        "resolved-ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -991,8 +991,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/ios/media_kit_libs_ios_video",
-        "ref": "263aae1413fc5afad9cc5198a0d3e172cc24e418",
-        "resolved-ref": "263aae1413fc5afad9cc5198a0d3e172cc24e418",
+        "ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
+        "resolved-ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1002,8 +1002,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/linux/media_kit_libs_linux",
-        "ref": "263aae1413fc5afad9cc5198a0d3e172cc24e418",
-        "resolved-ref": "263aae1413fc5afad9cc5198a0d3e172cc24e418",
+        "ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
+        "resolved-ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1013,8 +1013,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/macos/media_kit_libs_macos_video",
-        "ref": "263aae1413fc5afad9cc5198a0d3e172cc24e418",
-        "resolved-ref": "263aae1413fc5afad9cc5198a0d3e172cc24e418",
+        "ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
+        "resolved-ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1024,8 +1024,8 @@
       "dependency": "direct main",
       "description": {
         "path": "libs/universal/media_kit_libs_video",
-        "ref": "263aae1413fc5afad9cc5198a0d3e172cc24e418",
-        "resolved-ref": "263aae1413fc5afad9cc5198a0d3e172cc24e418",
+        "ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
+        "resolved-ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1035,8 +1035,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/windows/media_kit_libs_windows_video",
-        "ref": "263aae1413fc5afad9cc5198a0d3e172cc24e418",
-        "resolved-ref": "263aae1413fc5afad9cc5198a0d3e172cc24e418",
+        "ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
+        "resolved-ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1046,8 +1046,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit_video",
-        "ref": "263aae1413fc5afad9cc5198a0d3e172cc24e418",
-        "resolved-ref": "263aae1413fc5afad9cc5198a0d3e172cc24e418",
+        "ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
+        "resolved-ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1443,16 +1443,6 @@
       "source": "hosted",
       "version": "2.1.0"
     },
-    "screen_pixel": {
-      "dependency": "direct main",
-      "description": {
-        "name": "screen_pixel",
-        "sha256": "b7310d81d98289ba1d6fb381ec95094b30b43ee1e901fefb65a3cf4de7d77e6b",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.0.3"
-    },
     "screen_retriever": {
       "dependency": "transitive",
       "description": {
