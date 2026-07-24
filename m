From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kazumi: 2.2.0 -> 2.2.3
Date: Fri, 24 Jul 2026 16:11:47 +0000
Message-ID: <545281.patch.acad0dd57aa9@nixpkgs.nixlore.dev>
In-Reply-To: <545281@nixpkgs.nixlore.dev>
References: <545281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545281/commits/acad0dd57aa922b50265071e52ecb0dc89961376
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kazumi/git-hashes.json   | 18 +++----
 pkgs/by-name/ka/kazumi/package.nix       |  4 +-
 pkgs/by-name/ka/kazumi/pubspec.lock.json | 68 +++++++++++++++++-------
 3 files changed, 60 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/ka/kazumi/git-hashes.json b/pkgs/by-name/ka/kazumi/git-hashes.json
index 7d098ea2dbcd..a3a5b15cdb07 100644
--- a/pkgs/by-name/ka/kazumi/git-hashes.json
+++ b/pkgs/by-name/ka/kazumi/git-hashes.json
@@ -2,14 +2,14 @@
   "audio_service_mpris": "sha256-IVv1ioBpiK0VbnOFqnc9NbNn3Z+l9VN2clpCQjckBRo=",
   "audio_service_win": "sha256-OZq2waTr0WLJ6uki/VLdUBdDdui25PvXnMNFohs7gjs=",
   "desktop_webview_window": "sha256-KWON5aTPlVVrLidmnfpV+syWPYEngChOvkN7miIFjvE=",
-  "media_kit": "sha256-MZsIxwLrqMWOxa44vHlIf7TzYIJEzImRqpmyImoprPg=",
-  "media_kit_libs_android_video": "sha256-MZsIxwLrqMWOxa44vHlIf7TzYIJEzImRqpmyImoprPg=",
-  "media_kit_libs_ios_video": "sha256-MZsIxwLrqMWOxa44vHlIf7TzYIJEzImRqpmyImoprPg=",
-  "media_kit_libs_linux": "sha256-MZsIxwLrqMWOxa44vHlIf7TzYIJEzImRqpmyImoprPg=",
-  "media_kit_libs_macos_video": "sha256-MZsIxwLrqMWOxa44vHlIf7TzYIJEzImRqpmyImoprPg=",
-  "media_kit_libs_ohos": "sha256-MZsIxwLrqMWOxa44vHlIf7TzYIJEzImRqpmyImoprPg=",
-  "media_kit_libs_video": "sha256-MZsIxwLrqMWOxa44vHlIf7TzYIJEzImRqpmyImoprPg=",
-  "media_kit_libs_windows_video": "sha256-MZsIxwLrqMWOxa44vHlIf7TzYIJEzImRqpmyImoprPg=",
-  "media_kit_video": "sha256-MZsIxwLrqMWOxa44vHlIf7TzYIJEzImRqpmyImoprPg=",
+  "media_kit": "sha256-cKV7ST1egNdXLcsNTUcK7Xh/II72bl8cR3fJuf3/AyM=",
+  "media_kit_libs_android_video": "sha256-cKV7ST1egNdXLcsNTUcK7Xh/II72bl8cR3fJuf3/AyM=",
+  "media_kit_libs_ios_video": "sha256-cKV7ST1egNdXLcsNTUcK7Xh/II72bl8cR3fJuf3/AyM=",
+  "media_kit_libs_linux": "sha256-cKV7ST1egNdXLcsNTUcK7Xh/II72bl8cR3fJuf3/AyM=",
+  "media_kit_libs_macos_video": "sha256-cKV7ST1egNdXLcsNTUcK7Xh/II72bl8cR3fJuf3/AyM=",
+  "media_kit_libs_ohos": "sha256-cKV7ST1egNdXLcsNTUcK7Xh/II72bl8cR3fJuf3/AyM=",
+  "media_kit_libs_video": "sha256-cKV7ST1egNdXLcsNTUcK7Xh/II72bl8cR3fJuf3/AyM=",
+  "media_kit_libs_windows_video": "sha256-cKV7ST1egNdXLcsNTUcK7Xh/II72bl8cR3fJuf3/AyM=",
+  "media_kit_video": "sha256-cKV7ST1egNdXLcsNTUcK7Xh/II72bl8cR3fJuf3/AyM=",
   "webview_windows": "sha256-afBTwbam9YA0xvIYMtiJe+CKi8GWit1HqDR3J72r2o0="
 }
diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index dd288a2724bd..10c0e37cfb10 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -18,13 +18,13 @@
 }:
 
 let
-  version = "2.2.0";
+  version = "2.2.3";
 
   src = fetchFromGitHub {
     owner = "Predidit";
     repo = "Kazumi";
     tag = version;
-    hash = "sha256-xAXhESIGk3St2TgqLtUl6je7DlS4j4vD338T5t99OAE=";
+    hash = "sha256-CAc7KaTSYKy3UxLei8GPhDYbJURshChZoUhmFetBEuw=";
   };
 in
 flutter.buildFlutterApplication {
diff --git a/pkgs/by-name/ka/kazumi/pubspec.lock.json b/pkgs/by-name/ka/kazumi/pubspec.lock.json
index ccd5c300e2fe..d42d66e269c7 100644
--- a/pkgs/by-name/ka/kazumi/pubspec.lock.json
+++ b/pkgs/by-name/ka/kazumi/pubspec.lock.json
@@ -543,6 +543,16 @@
       "source": "hosted",
       "version": "7.0.1"
     },
+    "file_picker": {
+      "dependency": "direct main",
+      "description": {
+        "name": "file_picker",
+        "sha256": "57d9a1dd5063f85fa3107fb42d1faffda52fdc948cefd5fe5ea85267a5fc7343",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "10.3.10"
+    },
     "file_selector_linux": {
       "dependency": "transitive",
       "description": {
@@ -1147,6 +1157,26 @@
       "source": "hosted",
       "version": "1.3.0"
     },
+    "logging_appenders": {
+      "dependency": "transitive",
+      "description": {
+        "name": "logging_appenders",
+        "sha256": "7fefa09636824f312432721c0bf77967ab19003116650729bd202bdf98142d70",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.4.0+1"
+    },
+    "macos_secure_bookmarks": {
+      "dependency": "direct main",
+      "description": {
+        "name": "macos_secure_bookmarks",
+        "sha256": "c3163875f8fd530a1654a7cf8aa426e6e208d28bf05724a1d4960e4b7d2ca1c6",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.2.1"
+    },
     "matcher": {
       "dependency": "transitive",
       "description": {
@@ -1181,8 +1211,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit",
-        "ref": "652cfc765a43792be8bec429ea72296d5d96fb7d",
-        "resolved-ref": "652cfc765a43792be8bec429ea72296d5d96fb7d",
+        "ref": "b11ec8050d1f07ca117022f2da3260281676346f",
+        "resolved-ref": "b11ec8050d1f07ca117022f2da3260281676346f",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1192,8 +1222,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/android/media_kit_libs_android_video",
-        "ref": "652cfc765a43792be8bec429ea72296d5d96fb7d",
-        "resolved-ref": "652cfc765a43792be8bec429ea72296d5d96fb7d",
+        "ref": "b11ec8050d1f07ca117022f2da3260281676346f",
+        "resolved-ref": "b11ec8050d1f07ca117022f2da3260281676346f",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1203,8 +1233,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/ios/media_kit_libs_ios_video",
-        "ref": "652cfc765a43792be8bec429ea72296d5d96fb7d",
-        "resolved-ref": "652cfc765a43792be8bec429ea72296d5d96fb7d",
+        "ref": "b11ec8050d1f07ca117022f2da3260281676346f",
+        "resolved-ref": "b11ec8050d1f07ca117022f2da3260281676346f",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1214,8 +1244,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/linux/media_kit_libs_linux",
-        "ref": "652cfc765a43792be8bec429ea72296d5d96fb7d",
-        "resolved-ref": "652cfc765a43792be8bec429ea72296d5d96fb7d",
+        "ref": "b11ec8050d1f07ca117022f2da3260281676346f",
+        "resolved-ref": "b11ec8050d1f07ca117022f2da3260281676346f",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1225,8 +1255,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/macos/media_kit_libs_macos_video",
-        "ref": "652cfc765a43792be8bec429ea72296d5d96fb7d",
-        "resolved-ref": "652cfc765a43792be8bec429ea72296d5d96fb7d",
+        "ref": "b11ec8050d1f07ca117022f2da3260281676346f",
+        "resolved-ref": "b11ec8050d1f07ca117022f2da3260281676346f",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1236,8 +1266,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/ohos/media_kit_libs_ohos",
-        "ref": "652cfc765a43792be8bec429ea72296d5d96fb7d",
-        "resolved-ref": "652cfc765a43792be8bec429ea72296d5d96fb7d",
+        "ref": "b11ec8050d1f07ca117022f2da3260281676346f",
+        "resolved-ref": "b11ec8050d1f07ca117022f2da3260281676346f",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1247,8 +1277,8 @@
       "dependency": "direct main",
       "description": {
         "path": "libs/universal/media_kit_libs_video",
-        "ref": "652cfc765a43792be8bec429ea72296d5d96fb7d",
-        "resolved-ref": "652cfc765a43792be8bec429ea72296d5d96fb7d",
+        "ref": "b11ec8050d1f07ca117022f2da3260281676346f",
+        "resolved-ref": "b11ec8050d1f07ca117022f2da3260281676346f",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1258,8 +1288,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/windows/media_kit_libs_windows_video",
-        "ref": "652cfc765a43792be8bec429ea72296d5d96fb7d",
-        "resolved-ref": "652cfc765a43792be8bec429ea72296d5d96fb7d",
+        "ref": "b11ec8050d1f07ca117022f2da3260281676346f",
+        "resolved-ref": "b11ec8050d1f07ca117022f2da3260281676346f",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1269,8 +1299,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit_video",
-        "ref": "652cfc765a43792be8bec429ea72296d5d96fb7d",
-        "resolved-ref": "652cfc765a43792be8bec429ea72296d5d96fb7d",
+        "ref": "b11ec8050d1f07ca117022f2da3260281676346f",
+        "resolved-ref": "b11ec8050d1f07ca117022f2da3260281676346f",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -2416,6 +2446,6 @@
   },
   "sdks": {
     "dart": ">=3.11.0 <4.0.0",
-    "flutter": ">=3.44.5"
+    "flutter": ">=3.44.7"
   }
 }
