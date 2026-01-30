From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kazumi: 1.9.4 -> 1.9.6
Date: Fri, 30 Jan 2026 02:33:34 +0000
Message-ID: <485219.patch.b7327a97b2b7@nixpkgs.nixlore.dev>
In-Reply-To: <485219@nixpkgs.nixlore.dev>
References: <485219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485219/commits/b7327a97b2b71e75503131f0bcf703ce9925b59e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kazumi/git-hashes.json   | 16 +++++------
 pkgs/by-name/ka/kazumi/package.nix       |  4 +--
 pkgs/by-name/ka/kazumi/pubspec.lock.json | 34 ++++++++++++------------
 3 files changed, 27 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/ka/kazumi/git-hashes.json b/pkgs/by-name/ka/kazumi/git-hashes.json
index 025e0bb3141c..4c30eaaf5a27 100644
--- a/pkgs/by-name/ka/kazumi/git-hashes.json
+++ b/pkgs/by-name/ka/kazumi/git-hashes.json
@@ -1,12 +1,12 @@
 {
   "desktop_webview_window": "sha256-kkBPJvPVAChzk9eDL5xwZvonWobChW0C5dGQYTlQ8qA=",
-  "media_kit": "sha256-jMfpfakselaBaQ6wxoHObTvclVPJg1WF3hbup+WdzLE=",
-  "media_kit_libs_android_video": "sha256-jMfpfakselaBaQ6wxoHObTvclVPJg1WF3hbup+WdzLE=",
-  "media_kit_libs_ios_video": "sha256-jMfpfakselaBaQ6wxoHObTvclVPJg1WF3hbup+WdzLE=",
-  "media_kit_libs_linux": "sha256-jMfpfakselaBaQ6wxoHObTvclVPJg1WF3hbup+WdzLE=",
-  "media_kit_libs_macos_video": "sha256-jMfpfakselaBaQ6wxoHObTvclVPJg1WF3hbup+WdzLE=",
-  "media_kit_libs_video": "sha256-jMfpfakselaBaQ6wxoHObTvclVPJg1WF3hbup+WdzLE=",
-  "media_kit_libs_windows_video": "sha256-jMfpfakselaBaQ6wxoHObTvclVPJg1WF3hbup+WdzLE=",
-  "media_kit_video": "sha256-jMfpfakselaBaQ6wxoHObTvclVPJg1WF3hbup+WdzLE=",
+  "media_kit": "sha256-Az58j17UwEKYrxpJGlswhxMTEkO573xFsEijH0Od3v4=",
+  "media_kit_libs_android_video": "sha256-Az58j17UwEKYrxpJGlswhxMTEkO573xFsEijH0Od3v4=",
+  "media_kit_libs_ios_video": "sha256-Az58j17UwEKYrxpJGlswhxMTEkO573xFsEijH0Od3v4=",
+  "media_kit_libs_linux": "sha256-Az58j17UwEKYrxpJGlswhxMTEkO573xFsEijH0Od3v4=",
+  "media_kit_libs_macos_video": "sha256-Az58j17UwEKYrxpJGlswhxMTEkO573xFsEijH0Od3v4=",
+  "media_kit_libs_video": "sha256-Az58j17UwEKYrxpJGlswhxMTEkO573xFsEijH0Od3v4=",
+  "media_kit_libs_windows_video": "sha256-Az58j17UwEKYrxpJGlswhxMTEkO573xFsEijH0Od3v4=",
+  "media_kit_video": "sha256-Az58j17UwEKYrxpJGlswhxMTEkO573xFsEijH0Od3v4=",
   "webview_windows": "sha256-pDnCv8tkeeaodMcNggHOyvPPkoCfd0hvopTg1Uvx0sM="
 }
diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index 9f857e55512c..4acbd37484ec 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -18,13 +18,13 @@
 }:
 
 let
-  version = "1.9.4";
+  version = "1.9.6";
 
   src = fetchFromGitHub {
     owner = "Predidit";
     repo = "Kazumi";
     tag = version;
-    hash = "sha256-xWbk81y+cA/iJCttZAKR1EfSkA7u9+aLFnty548Bv0g=";
+    hash = "sha256-SNPG+k03RhNuveNaDSscPQeaqh0QXkpqZ2D1JvMtAYM=";
   };
 in
 flutter338.buildFlutterApplication {
diff --git a/pkgs/by-name/ka/kazumi/pubspec.lock.json b/pkgs/by-name/ka/kazumi/pubspec.lock.json
index 2de2076b8004..235c135f9b47 100644
--- a/pkgs/by-name/ka/kazumi/pubspec.lock.json
+++ b/pkgs/by-name/ka/kazumi/pubspec.lock.json
@@ -909,8 +909,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit",
-        "ref": "7b248251fc274f986635876946130f2afc78c959",
-        "resolved-ref": "7b248251fc274f986635876946130f2afc78c959",
+        "ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
+        "resolved-ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -920,8 +920,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/android/media_kit_libs_android_video",
-        "ref": "7b248251fc274f986635876946130f2afc78c959",
-        "resolved-ref": "7b248251fc274f986635876946130f2afc78c959",
+        "ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
+        "resolved-ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -931,8 +931,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/ios/media_kit_libs_ios_video",
-        "ref": "7b248251fc274f986635876946130f2afc78c959",
-        "resolved-ref": "7b248251fc274f986635876946130f2afc78c959",
+        "ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
+        "resolved-ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -942,8 +942,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/linux/media_kit_libs_linux",
-        "ref": "7b248251fc274f986635876946130f2afc78c959",
-        "resolved-ref": "7b248251fc274f986635876946130f2afc78c959",
+        "ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
+        "resolved-ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -953,8 +953,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/macos/media_kit_libs_macos_video",
-        "ref": "7b248251fc274f986635876946130f2afc78c959",
-        "resolved-ref": "7b248251fc274f986635876946130f2afc78c959",
+        "ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
+        "resolved-ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -964,8 +964,8 @@
       "dependency": "direct main",
       "description": {
         "path": "libs/universal/media_kit_libs_video",
-        "ref": "7b248251fc274f986635876946130f2afc78c959",
-        "resolved-ref": "7b248251fc274f986635876946130f2afc78c959",
+        "ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
+        "resolved-ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -975,8 +975,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/windows/media_kit_libs_windows_video",
-        "ref": "7b248251fc274f986635876946130f2afc78c959",
-        "resolved-ref": "7b248251fc274f986635876946130f2afc78c959",
+        "ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
+        "resolved-ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -986,8 +986,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit_video",
-        "ref": "7b248251fc274f986635876946130f2afc78c959",
-        "resolved-ref": "7b248251fc274f986635876946130f2afc78c959",
+        "ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
+        "resolved-ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -2133,6 +2133,6 @@
   },
   "sdks": {
     "dart": ">=3.9.0 <4.0.0",
-    "flutter": ">=3.38.6"
+    "flutter": ">=3.38.9"
   }
 }
