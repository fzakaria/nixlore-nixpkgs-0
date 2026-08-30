From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fladder: 0.10.3 -> 0.11.0
Date: Sun, 30 Aug 2026 08:44:46 +0000
Message-ID: <557933.patch.d966b0b3930f@nixpkgs.nixlore.dev>
In-Reply-To: <557933@nixpkgs.nixlore.dev>
References: <557933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557933/commits/d966b0b3930fb74eca51db519452a4a76fa52d21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fladder/git-hashes.json   | 17 ++++++------
 pkgs/by-name/fl/fladder/package.nix       |  4 +--
 pkgs/by-name/fl/fladder/pubspec.lock.json | 33 +++++++++++++++--------
 3 files changed, 33 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/fl/fladder/git-hashes.json b/pkgs/by-name/fl/fladder/git-hashes.json
index dd101c41ff60..16b6cd26638f 100644
--- a/pkgs/by-name/fl/fladder/git-hashes.json
+++ b/pkgs/by-name/fl/fladder/git-hashes.json
@@ -1,10 +1,11 @@
 {
-  "media_kit": "sha256-wQ5HOztwfJRymo+GzgTgHcRS/rzJfZcvBul5teSf/h8=",
-  "media_kit_libs_android_video": "sha256-wQ5HOztwfJRymo+GzgTgHcRS/rzJfZcvBul5teSf/h8=",
-  "media_kit_libs_ios_video": "sha256-wQ5HOztwfJRymo+GzgTgHcRS/rzJfZcvBul5teSf/h8=",
-  "media_kit_libs_linux": "sha256-wQ5HOztwfJRymo+GzgTgHcRS/rzJfZcvBul5teSf/h8=",
-  "media_kit_libs_macos_video": "sha256-wQ5HOztwfJRymo+GzgTgHcRS/rzJfZcvBul5teSf/h8=",
-  "media_kit_libs_video": "sha256-wQ5HOztwfJRymo+GzgTgHcRS/rzJfZcvBul5teSf/h8=",
-  "media_kit_libs_windows_video": "sha256-wQ5HOztwfJRymo+GzgTgHcRS/rzJfZcvBul5teSf/h8=",
-  "media_kit_video": "sha256-wQ5HOztwfJRymo+GzgTgHcRS/rzJfZcvBul5teSf/h8="
+  "media_kit": "sha256-33cbQ3WANTCHlg0YQ+1I8Avg4kI2nszhhIEwbBrkazM=",
+  "media_kit_libs_android_video": "sha256-33cbQ3WANTCHlg0YQ+1I8Avg4kI2nszhhIEwbBrkazM=",
+  "media_kit_libs_ios_video": "sha256-33cbQ3WANTCHlg0YQ+1I8Avg4kI2nszhhIEwbBrkazM=",
+  "media_kit_libs_linux": "sha256-33cbQ3WANTCHlg0YQ+1I8Avg4kI2nszhhIEwbBrkazM=",
+  "media_kit_libs_macos_video": "sha256-33cbQ3WANTCHlg0YQ+1I8Avg4kI2nszhhIEwbBrkazM=",
+  "media_kit_libs_video": "sha256-33cbQ3WANTCHlg0YQ+1I8Avg4kI2nszhhIEwbBrkazM=",
+  "media_kit_libs_windows_video": "sha256-33cbQ3WANTCHlg0YQ+1I8Avg4kI2nszhhIEwbBrkazM=",
+  "media_kit_video": "sha256-33cbQ3WANTCHlg0YQ+1I8Avg4kI2nszhhIEwbBrkazM=",
+  "pip": "sha256-u6Yl5ejxAuVuFMO0XXYjLVC4iYx6PBJyctNVedFr42E="
 }
diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
index 60b60a7ee6a7..cc82124d5802 100644
--- a/pkgs/by-name/fl/fladder/package.nix
+++ b/pkgs/by-name/fl/fladder/package.nix
@@ -24,13 +24,13 @@ let
   flutter = flutter335;
   sourceBuild = flutter.buildFlutterApplication (finalAttrs: {
     pname = "fladder";
-    version = "0.10.3";
+    version = "0.11.0";
 
     src = fetchFromGitHub {
       owner = "DonutWare";
       repo = "Fladder";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-0eFHylRi2UVaKRG7K3tDZVscgoiL5xFrtFhZiJxj4Mk=";
+      hash = "sha256-oE1nlKH//FFVuOXGByX8cL+q6TA29VPJuoKoz2HLO8g=";
     };
 
     inherit targetFlutterPlatform;
diff --git a/pkgs/by-name/fl/fladder/pubspec.lock.json b/pkgs/by-name/fl/fladder/pubspec.lock.json
index 272ea5e91c8f..52f11492d606 100644
--- a/pkgs/by-name/fl/fladder/pubspec.lock.json
+++ b/pkgs/by-name/fl/fladder/pubspec.lock.json
@@ -121,14 +121,14 @@
       "version": "0.1.4"
     },
     "audio_session": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "audio_session",
-        "sha256": "8f96a7fecbb718cb093070f868b4cdcb8a9b1053dce342ff8ab2fde10eb9afb7",
+        "sha256": "f9e7711a0e24ca8b40f5d7ac374c3c6e55016f3157912badd18199cdbbca5c4d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.2"
+      "version": "0.2.4"
     },
     "auto_route": {
       "dependency": "direct main",
@@ -1589,7 +1589,7 @@
       "description": {
         "path": "media_kit",
         "ref": "main",
-        "resolved-ref": "34bde583caa800bf2beb06ec6287c943eda24296",
+        "resolved-ref": "cb56b5a6149f1e51086eba473c7e48041c54ab12",
         "url": "https://github.com/DonutWare/media-kit.git"
       },
       "source": "git",
@@ -1600,7 +1600,7 @@
       "description": {
         "path": "libs/android/media_kit_libs_android_video",
         "ref": "HEAD",
-        "resolved-ref": "34bde583caa800bf2beb06ec6287c943eda24296",
+        "resolved-ref": "cb56b5a6149f1e51086eba473c7e48041c54ab12",
         "url": "https://github.com/DonutWare/media-kit.git"
       },
       "source": "git",
@@ -1611,7 +1611,7 @@
       "description": {
         "path": "libs/ios/media_kit_libs_ios_video",
         "ref": "HEAD",
-        "resolved-ref": "34bde583caa800bf2beb06ec6287c943eda24296",
+        "resolved-ref": "cb56b5a6149f1e51086eba473c7e48041c54ab12",
         "url": "https://github.com/DonutWare/media-kit.git"
       },
       "source": "git",
@@ -1622,7 +1622,7 @@
       "description": {
         "path": "libs/linux/media_kit_libs_linux",
         "ref": "HEAD",
-        "resolved-ref": "34bde583caa800bf2beb06ec6287c943eda24296",
+        "resolved-ref": "cb56b5a6149f1e51086eba473c7e48041c54ab12",
         "url": "https://github.com/DonutWare/media-kit.git"
       },
       "source": "git",
@@ -1633,7 +1633,7 @@
       "description": {
         "path": "libs/macos/media_kit_libs_macos_video",
         "ref": "HEAD",
-        "resolved-ref": "34bde583caa800bf2beb06ec6287c943eda24296",
+        "resolved-ref": "cb56b5a6149f1e51086eba473c7e48041c54ab12",
         "url": "https://github.com/DonutWare/media-kit.git"
       },
       "source": "git",
@@ -1644,7 +1644,7 @@
       "description": {
         "path": "libs/universal/media_kit_libs_video",
         "ref": "main",
-        "resolved-ref": "34bde583caa800bf2beb06ec6287c943eda24296",
+        "resolved-ref": "cb56b5a6149f1e51086eba473c7e48041c54ab12",
         "url": "https://github.com/DonutWare/media-kit.git"
       },
       "source": "git",
@@ -1655,7 +1655,7 @@
       "description": {
         "path": "libs/windows/media_kit_libs_windows_video",
         "ref": "HEAD",
-        "resolved-ref": "34bde583caa800bf2beb06ec6287c943eda24296",
+        "resolved-ref": "cb56b5a6149f1e51086eba473c7e48041c54ab12",
         "url": "https://github.com/DonutWare/media-kit.git"
       },
       "source": "git",
@@ -1666,7 +1666,7 @@
       "description": {
         "path": "media_kit_video",
         "ref": "main",
-        "resolved-ref": "34bde583caa800bf2beb06ec6287c943eda24296",
+        "resolved-ref": "cb56b5a6149f1e51086eba473c7e48041c54ab12",
         "url": "https://github.com/DonutWare/media-kit.git"
       },
       "source": "git",
@@ -1942,6 +1942,17 @@
       "source": "hosted",
       "version": "26.1.0"
     },
+    "pip": {
+      "dependency": "direct main",
+      "description": {
+        "path": ".",
+        "ref": "0.0.3.1",
+        "resolved-ref": "3eaa141d09dbd7fca995bf6c535c055aa173dba8",
+        "url": "https://github.com/DonutWare/pip.git"
+      },
+      "source": "git",
+      "version": "0.0.3"
+    },
     "platform": {
       "dependency": "transitive",
       "description": {
