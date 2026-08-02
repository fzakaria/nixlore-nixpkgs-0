From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kazumi: 2.2.3 -> 2.2.6
Date: Sun, 02 Aug 2026 16:19:35 +0000
Message-ID: <548471.patch.e5a2cc86eb4e@nixpkgs.nixlore.dev>
In-Reply-To: <548471@nixpkgs.nixlore.dev>
References: <548471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548471/commits/e5a2cc86eb4ec3faa564f7e208bc0faaab20ec8e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kazumi/git-hashes.json   | 18 ++++-----
 pkgs/by-name/ka/kazumi/package.nix       |  4 +-
 pkgs/by-name/ka/kazumi/pubspec.lock.json | 48 ++++++++++--------------
 3 files changed, 30 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/ka/kazumi/git-hashes.json b/pkgs/by-name/ka/kazumi/git-hashes.json
index a3a5b15cdb07..500fc50fd9cc 100644
--- a/pkgs/by-name/ka/kazumi/git-hashes.json
+++ b/pkgs/by-name/ka/kazumi/git-hashes.json
@@ -2,14 +2,14 @@
   "audio_service_mpris": "sha256-IVv1ioBpiK0VbnOFqnc9NbNn3Z+l9VN2clpCQjckBRo=",
   "audio_service_win": "sha256-OZq2waTr0WLJ6uki/VLdUBdDdui25PvXnMNFohs7gjs=",
   "desktop_webview_window": "sha256-KWON5aTPlVVrLidmnfpV+syWPYEngChOvkN7miIFjvE=",
-  "media_kit": "sha256-cKV7ST1egNdXLcsNTUcK7Xh/II72bl8cR3fJuf3/AyM=",
-  "media_kit_libs_android_video": "sha256-cKV7ST1egNdXLcsNTUcK7Xh/II72bl8cR3fJuf3/AyM=",
-  "media_kit_libs_ios_video": "sha256-cKV7ST1egNdXLcsNTUcK7Xh/II72bl8cR3fJuf3/AyM=",
-  "media_kit_libs_linux": "sha256-cKV7ST1egNdXLcsNTUcK7Xh/II72bl8cR3fJuf3/AyM=",
-  "media_kit_libs_macos_video": "sha256-cKV7ST1egNdXLcsNTUcK7Xh/II72bl8cR3fJuf3/AyM=",
-  "media_kit_libs_ohos": "sha256-cKV7ST1egNdXLcsNTUcK7Xh/II72bl8cR3fJuf3/AyM=",
-  "media_kit_libs_video": "sha256-cKV7ST1egNdXLcsNTUcK7Xh/II72bl8cR3fJuf3/AyM=",
-  "media_kit_libs_windows_video": "sha256-cKV7ST1egNdXLcsNTUcK7Xh/II72bl8cR3fJuf3/AyM=",
-  "media_kit_video": "sha256-cKV7ST1egNdXLcsNTUcK7Xh/II72bl8cR3fJuf3/AyM=",
+  "media_kit": "sha256-nM6WJalSotWWvpEvDxaNXynEIMNh2yj5MSn7lLLcJsA=",
+  "media_kit_libs_android_video": "sha256-nM6WJalSotWWvpEvDxaNXynEIMNh2yj5MSn7lLLcJsA=",
+  "media_kit_libs_ios_video": "sha256-nM6WJalSotWWvpEvDxaNXynEIMNh2yj5MSn7lLLcJsA=",
+  "media_kit_libs_linux": "sha256-nM6WJalSotWWvpEvDxaNXynEIMNh2yj5MSn7lLLcJsA=",
+  "media_kit_libs_macos_video": "sha256-nM6WJalSotWWvpEvDxaNXynEIMNh2yj5MSn7lLLcJsA=",
+  "media_kit_libs_ohos": "sha256-nM6WJalSotWWvpEvDxaNXynEIMNh2yj5MSn7lLLcJsA=",
+  "media_kit_libs_video": "sha256-nM6WJalSotWWvpEvDxaNXynEIMNh2yj5MSn7lLLcJsA=",
+  "media_kit_libs_windows_video": "sha256-nM6WJalSotWWvpEvDxaNXynEIMNh2yj5MSn7lLLcJsA=",
+  "media_kit_video": "sha256-nM6WJalSotWWvpEvDxaNXynEIMNh2yj5MSn7lLLcJsA=",
   "webview_windows": "sha256-afBTwbam9YA0xvIYMtiJe+CKi8GWit1HqDR3J72r2o0="
 }
diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index dd2628868ad3..b5efafdf28f5 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -20,13 +20,13 @@
 }:
 
 let
-  version = "2.2.3";
+  version = "2.2.6";
 
   src = fetchFromGitHub {
     owner = "Predidit";
     repo = "Kazumi";
     tag = version;
-    hash = "sha256-CAc7KaTSYKy3UxLei8GPhDYbJURshChZoUhmFetBEuw=";
+    hash = "sha256-a2N9ucF+KNHmQ7hnL9GPOLYM4S9DEFlQ0I9mzLM5eEU=";
   };
 in
 flutter.buildFlutterApplication {
diff --git a/pkgs/by-name/ka/kazumi/pubspec.lock.json b/pkgs/by-name/ka/kazumi/pubspec.lock.json
index d42d66e269c7..061ac7342793 100644
--- a/pkgs/by-name/ka/kazumi/pubspec.lock.json
+++ b/pkgs/by-name/ka/kazumi/pubspec.lock.json
@@ -262,16 +262,6 @@
       "source": "hosted",
       "version": "0.3.1"
     },
-    "card_settings_ui": {
-      "dependency": "direct main",
-      "description": {
-        "name": "card_settings_ui",
-        "sha256": "73670e4685d44fed8e9669e813153801825eea6f7a2845665e3a5a8631761e6c",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.0.1"
-    },
     "characters": {
       "dependency": "transitive",
       "description": {
@@ -1211,8 +1201,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit",
-        "ref": "b11ec8050d1f07ca117022f2da3260281676346f",
-        "resolved-ref": "b11ec8050d1f07ca117022f2da3260281676346f",
+        "ref": "e3d51713f085068da32fb502ee65885547042661",
+        "resolved-ref": "e3d51713f085068da32fb502ee65885547042661",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1222,8 +1212,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/android/media_kit_libs_android_video",
-        "ref": "b11ec8050d1f07ca117022f2da3260281676346f",
-        "resolved-ref": "b11ec8050d1f07ca117022f2da3260281676346f",
+        "ref": "e3d51713f085068da32fb502ee65885547042661",
+        "resolved-ref": "e3d51713f085068da32fb502ee65885547042661",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1233,8 +1223,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/ios/media_kit_libs_ios_video",
-        "ref": "b11ec8050d1f07ca117022f2da3260281676346f",
-        "resolved-ref": "b11ec8050d1f07ca117022f2da3260281676346f",
+        "ref": "e3d51713f085068da32fb502ee65885547042661",
+        "resolved-ref": "e3d51713f085068da32fb502ee65885547042661",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1244,8 +1234,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/linux/media_kit_libs_linux",
-        "ref": "b11ec8050d1f07ca117022f2da3260281676346f",
-        "resolved-ref": "b11ec8050d1f07ca117022f2da3260281676346f",
+        "ref": "e3d51713f085068da32fb502ee65885547042661",
+        "resolved-ref": "e3d51713f085068da32fb502ee65885547042661",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1255,8 +1245,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/macos/media_kit_libs_macos_video",
-        "ref": "b11ec8050d1f07ca117022f2da3260281676346f",
-        "resolved-ref": "b11ec8050d1f07ca117022f2da3260281676346f",
+        "ref": "e3d51713f085068da32fb502ee65885547042661",
+        "resolved-ref": "e3d51713f085068da32fb502ee65885547042661",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1266,8 +1256,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/ohos/media_kit_libs_ohos",
-        "ref": "b11ec8050d1f07ca117022f2da3260281676346f",
-        "resolved-ref": "b11ec8050d1f07ca117022f2da3260281676346f",
+        "ref": "e3d51713f085068da32fb502ee65885547042661",
+        "resolved-ref": "e3d51713f085068da32fb502ee65885547042661",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1277,8 +1267,8 @@
       "dependency": "direct main",
       "description": {
         "path": "libs/universal/media_kit_libs_video",
-        "ref": "b11ec8050d1f07ca117022f2da3260281676346f",
-        "resolved-ref": "b11ec8050d1f07ca117022f2da3260281676346f",
+        "ref": "e3d51713f085068da32fb502ee65885547042661",
+        "resolved-ref": "e3d51713f085068da32fb502ee65885547042661",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1288,8 +1278,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/windows/media_kit_libs_windows_video",
-        "ref": "b11ec8050d1f07ca117022f2da3260281676346f",
-        "resolved-ref": "b11ec8050d1f07ca117022f2da3260281676346f",
+        "ref": "e3d51713f085068da32fb502ee65885547042661",
+        "resolved-ref": "e3d51713f085068da32fb502ee65885547042661",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1299,8 +1289,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit_video",
-        "ref": "b11ec8050d1f07ca117022f2da3260281676346f",
-        "resolved-ref": "b11ec8050d1f07ca117022f2da3260281676346f",
+        "ref": "e3d51713f085068da32fb502ee65885547042661",
+        "resolved-ref": "e3d51713f085068da32fb502ee65885547042661",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -2446,6 +2436,6 @@
   },
   "sdks": {
     "dart": ">=3.11.0 <4.0.0",
-    "flutter": ">=3.44.7"
+    "flutter": ">=3.44.8"
   }
 }
