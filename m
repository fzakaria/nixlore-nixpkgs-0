From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kazumi: 2.0.3 -> 2.0.5
Date: Sun, 08 Mar 2026 11:49:01 +0000
Message-ID: <497877.patch.321c9a9d4b6c@nixpkgs.nixlore.dev>
In-Reply-To: <497877@nixpkgs.nixlore.dev>
References: <497877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497877/commits/321c9a9d4b6c673bc7e94376c47b0a64decc4e20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kazumi/git-hashes.json   | 20 ++++----
 pkgs/by-name/ka/kazumi/package.nix       |  4 +-
 pkgs/by-name/ka/kazumi/pubspec.lock.json | 60 ++++++++++++++----------
 3 files changed, 47 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/ka/kazumi/git-hashes.json b/pkgs/by-name/ka/kazumi/git-hashes.json
index b8cb0b1d50ca..d2cfed966fce 100644
--- a/pkgs/by-name/ka/kazumi/git-hashes.json
+++ b/pkgs/by-name/ka/kazumi/git-hashes.json
@@ -1,13 +1,13 @@
 {
   "desktop_webview_window": "sha256-4nTulOxPTV7sePokTY7xJTwulyucvf4JZKw860P8pbA=",
-  "media_kit": "sha256-lYTMz1sUqJXUaNo0ejfXwQsxjxFjuVpENTS1Ucasboc=",
-  "media_kit_libs_android_video": "sha256-lYTMz1sUqJXUaNo0ejfXwQsxjxFjuVpENTS1Ucasboc=",
-  "media_kit_libs_ios_video": "sha256-lYTMz1sUqJXUaNo0ejfXwQsxjxFjuVpENTS1Ucasboc=",
-  "media_kit_libs_linux": "sha256-lYTMz1sUqJXUaNo0ejfXwQsxjxFjuVpENTS1Ucasboc=",
-  "media_kit_libs_macos_video": "sha256-lYTMz1sUqJXUaNo0ejfXwQsxjxFjuVpENTS1Ucasboc=",
-  "media_kit_libs_ohos": "sha256-lYTMz1sUqJXUaNo0ejfXwQsxjxFjuVpENTS1Ucasboc=",
-  "media_kit_libs_video": "sha256-lYTMz1sUqJXUaNo0ejfXwQsxjxFjuVpENTS1Ucasboc=",
-  "media_kit_libs_windows_video": "sha256-lYTMz1sUqJXUaNo0ejfXwQsxjxFjuVpENTS1Ucasboc=",
-  "media_kit_video": "sha256-lYTMz1sUqJXUaNo0ejfXwQsxjxFjuVpENTS1Ucasboc=",
-  "webview_windows": "sha256-CFB1eh9eQaHIz1l3hW2GSn5mpja8dZRsS2Ln11CVAX4="
+  "media_kit": "sha256-3eAIaq8VFGreb2DUK5WDIiesX2+sr9NpDP/WH8Ztzrc=",
+  "media_kit_libs_android_video": "sha256-3eAIaq8VFGreb2DUK5WDIiesX2+sr9NpDP/WH8Ztzrc=",
+  "media_kit_libs_ios_video": "sha256-3eAIaq8VFGreb2DUK5WDIiesX2+sr9NpDP/WH8Ztzrc=",
+  "media_kit_libs_linux": "sha256-3eAIaq8VFGreb2DUK5WDIiesX2+sr9NpDP/WH8Ztzrc=",
+  "media_kit_libs_macos_video": "sha256-3eAIaq8VFGreb2DUK5WDIiesX2+sr9NpDP/WH8Ztzrc=",
+  "media_kit_libs_ohos": "sha256-3eAIaq8VFGreb2DUK5WDIiesX2+sr9NpDP/WH8Ztzrc=",
+  "media_kit_libs_video": "sha256-3eAIaq8VFGreb2DUK5WDIiesX2+sr9NpDP/WH8Ztzrc=",
+  "media_kit_libs_windows_video": "sha256-3eAIaq8VFGreb2DUK5WDIiesX2+sr9NpDP/WH8Ztzrc=",
+  "media_kit_video": "sha256-3eAIaq8VFGreb2DUK5WDIiesX2+sr9NpDP/WH8Ztzrc=",
+  "webview_windows": "sha256-YMOv3wRqsXqoccdDCv4dj10Pc1UkO9OuJWckNujMr5A="
 }
diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index 9315468c33f0..1cbcf88c5ccc 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -18,13 +18,13 @@
 }:
 
 let
-  version = "2.0.3";
+  version = "2.0.5";
 
   src = fetchFromGitHub {
     owner = "Predidit";
     repo = "Kazumi";
     tag = version;
-    hash = "sha256-dXVpuxs2+v6voNn+gUZbYa6XxRDwKWnLd3mASLYHHl0=";
+    hash = "sha256-sIFgy8opaGxUyKfJqdzf1h3C6R6/7RhJXc1245COXhU=";
   };
 in
 flutter338.buildFlutterApplication {
diff --git a/pkgs/by-name/ka/kazumi/pubspec.lock.json b/pkgs/by-name/ka/kazumi/pubspec.lock.json
index 5b54a534a156..713b38f929c2 100644
--- a/pkgs/by-name/ka/kazumi/pubspec.lock.json
+++ b/pkgs/by-name/ka/kazumi/pubspec.lock.json
@@ -310,6 +310,16 @@
       "source": "hosted",
       "version": "3.1.2"
     },
+    "cookie_jar": {
+      "dependency": "direct main",
+      "description": {
+        "name": "cookie_jar",
+        "sha256": "963da02c1ef64cb5ac20de948c9e5940aa351f1e34a12b1d327c83d85b7e8fff",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.0.9"
+    },
     "crypto": {
       "dependency": "transitive",
       "description": {
@@ -899,11 +909,11 @@
       "dependency": "transitive",
       "description": {
         "name": "matcher",
-        "sha256": "12956d0ad8390bbcc63ca2e1469c0619946ccb52809807067a7020d57e647aa6",
+        "sha256": "dc0b7dc7651697ea4ff3e69ef44b0407ea32c487a39fff6a4004fa585e901861",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.12.18"
+      "version": "0.12.19"
     },
     "material_color_utilities": {
       "dependency": "direct main",
@@ -919,8 +929,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit",
-        "ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
-        "resolved-ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
+        "ref": "4cd7c29566da395229c398d2ec4d0ef96b5e8970",
+        "resolved-ref": "4cd7c29566da395229c398d2ec4d0ef96b5e8970",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -930,8 +940,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/android/media_kit_libs_android_video",
-        "ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
-        "resolved-ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
+        "ref": "4cd7c29566da395229c398d2ec4d0ef96b5e8970",
+        "resolved-ref": "4cd7c29566da395229c398d2ec4d0ef96b5e8970",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -941,8 +951,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/ios/media_kit_libs_ios_video",
-        "ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
-        "resolved-ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
+        "ref": "4cd7c29566da395229c398d2ec4d0ef96b5e8970",
+        "resolved-ref": "4cd7c29566da395229c398d2ec4d0ef96b5e8970",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -952,8 +962,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/linux/media_kit_libs_linux",
-        "ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
-        "resolved-ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
+        "ref": "4cd7c29566da395229c398d2ec4d0ef96b5e8970",
+        "resolved-ref": "4cd7c29566da395229c398d2ec4d0ef96b5e8970",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -963,8 +973,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/macos/media_kit_libs_macos_video",
-        "ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
-        "resolved-ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
+        "ref": "4cd7c29566da395229c398d2ec4d0ef96b5e8970",
+        "resolved-ref": "4cd7c29566da395229c398d2ec4d0ef96b5e8970",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -974,8 +984,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/ohos/media_kit_libs_ohos",
-        "ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
-        "resolved-ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
+        "ref": "4cd7c29566da395229c398d2ec4d0ef96b5e8970",
+        "resolved-ref": "4cd7c29566da395229c398d2ec4d0ef96b5e8970",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -985,8 +995,8 @@
       "dependency": "direct main",
       "description": {
         "path": "libs/universal/media_kit_libs_video",
-        "ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
-        "resolved-ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
+        "ref": "4cd7c29566da395229c398d2ec4d0ef96b5e8970",
+        "resolved-ref": "4cd7c29566da395229c398d2ec4d0ef96b5e8970",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -996,8 +1006,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/windows/media_kit_libs_windows_video",
-        "ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
-        "resolved-ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
+        "ref": "4cd7c29566da395229c398d2ec4d0ef96b5e8970",
+        "resolved-ref": "4cd7c29566da395229c398d2ec4d0ef96b5e8970",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1007,8 +1017,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit_video",
-        "ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
-        "resolved-ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
+        "ref": "4cd7c29566da395229c398d2ec4d0ef96b5e8970",
+        "resolved-ref": "4cd7c29566da395229c398d2ec4d0ef96b5e8970",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1744,11 +1754,11 @@
       "dependency": "transitive",
       "description": {
         "name": "test_api",
-        "sha256": "93167629bfc610f71560ab9312acdda4959de4df6fac7492c89ff0d3886f6636",
+        "sha256": "8161c84903fd860b26bfdefb7963b3f0b68fee7adea0f59ef805ecca346f0c7a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.9"
+      "version": "0.7.10"
     },
     "tray_manager": {
       "dependency": "direct main",
@@ -2044,8 +2054,8 @@
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "9b9aabb2452e53d8d32bf59d571520fdfbaa7c21",
-        "resolved-ref": "9b9aabb2452e53d8d32bf59d571520fdfbaa7c21",
+        "ref": "1b9e83371356c04d8b0fb7ab1d20ebacf5cf9764",
+        "resolved-ref": "1b9e83371356c04d8b0fb7ab1d20ebacf5cf9764",
         "url": "https://github.com/Predidit/flutter-webview-windows.git"
       },
       "source": "git",
@@ -2134,6 +2144,6 @@
   },
   "sdks": {
     "dart": ">=3.9.0 <4.0.0",
-    "flutter": ">=3.41.2"
+    "flutter": ">=3.41.4"
   }
 }
