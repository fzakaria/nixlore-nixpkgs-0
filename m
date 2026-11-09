From: "William Huebner" <wilhueb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plezy: 2.25.0 -> 2.26.0
Date: Mon, 09 Nov 2026 02:31:18 +0000
Message-ID: <585230.patch.a2aac76a7a26@nixpkgs.nixlore.dev>
In-Reply-To: <585230@nixpkgs.nixlore.dev>
References: <585230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585230/commits/a2aac76a7a26e05261dbfbb482fc3ef083e23589
X-GitHub-Login: wthueb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/edde746/plezy/releases/tag/2.26.0
---
 pkgs/by-name/pl/plezy/git-hashes.json   | 2 +-
 pkgs/by-name/pl/plezy/package.nix       | 6 +++---
 pkgs/by-name/pl/plezy/pubspec.lock.json | 6 +++---
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pl/plezy/git-hashes.json b/pkgs/by-name/pl/plezy/git-hashes.json
index 9e3d4d445923..d311037f8971 100644
--- a/pkgs/by-name/pl/plezy/git-hashes.json
+++ b/pkgs/by-name/pl/plezy/git-hashes.json
@@ -3,7 +3,7 @@
   "auto_updater_macos": "sha256-787cMkeT2BlfwVcy4y46XkWioNqLKJgQ/CCxQvERa+A=",
   "auto_updater_platform_interface": "sha256-787cMkeT2BlfwVcy4y46XkWioNqLKJgQ/CCxQvERa+A=",
   "auto_updater_windows": "sha256-787cMkeT2BlfwVcy4y46XkWioNqLKJgQ/CCxQvERa+A=",
-  "background_downloader": "sha256-vsvvaMCzCvnexJPHdB33a07wBRgSqhdHVVstrpNGY/4=",
+  "background_downloader": "sha256-fTyiUSVnNv2hkAntE6Alg4X2f1rzxeAtaKUDaAcPobg=",
   "connectivity_plus": "sha256-sVUG5/6GF0Eu47BgUCkgbGi8w1ip5o0yQS00NnNjAGs=",
   "os_media_controls": "sha256-cNNTqIVJy9Yo7IrBAbIQFngOCT6ccWnOHVti7B/5jsQ="
 }
diff --git a/pkgs/by-name/pl/plezy/package.nix b/pkgs/by-name/pl/plezy/package.nix
index 6332d9ec8a1a..272d0676bcb5 100644
--- a/pkgs/by-name/pl/plezy/package.nix
+++ b/pkgs/by-name/pl/plezy/package.nix
@@ -24,13 +24,13 @@
 }:
 let
   pname = "plezy";
-  version = "2.25.0";
+  version = "2.26.0";
 
   src = fetchFromGitHub {
     owner = "edde746";
     repo = "plezy";
     tag = version;
-    hash = "sha256-m2nhpFaRbSOhqqje7Ru9Ilw2R0bR2YblqPC2YsnCils=";
+    hash = "sha256-B3YQQgh9gt/zkuzsnhauGUWbyDnApkQyyAF7eVIz3n4=";
   };
 
   simdutf = fetchurl {
@@ -141,7 +141,7 @@ let
 
     src = fetchurl {
       url = "https://github.com/edde746/plezy/releases/download/${version}/plezy-macos.dmg";
-      hash = "sha256-dO6+N4SW2HtsLWdev6jPOZMBeZRF9X8WDfCkan5U+p0=";
+      hash = "sha256-D1jp/y0QJeNaY3NlW5HsRCnB/4+uwo7fizk0tR2wTww=";
     };
 
     nativeBuildInputs = [
diff --git a/pkgs/by-name/pl/plezy/pubspec.lock.json b/pkgs/by-name/pl/plezy/pubspec.lock.json
index 1d82d8f3cffd..14e2dc60403d 100644
--- a/pkgs/by-name/pl/plezy/pubspec.lock.json
+++ b/pkgs/by-name/pl/plezy/pubspec.lock.json
@@ -128,8 +128,8 @@
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "7c341be73df8a6a5ddccb06124807ac250a32bc1",
-        "resolved-ref": "7c341be73df8a6a5ddccb06124807ac250a32bc1",
+        "ref": "afa3fe68080327cfa87e725a38961bf5d2e35307",
+        "resolved-ref": "afa3fe68080327cfa87e725a38961bf5d2e35307",
         "url": "https://github.com/edde746/background_downloader"
       },
       "source": "git",
@@ -1794,7 +1794,7 @@
       "version": "1.1.1"
     },
     "web_socket": {
-      "dependency": "direct dev",
+      "dependency": "direct main",
       "description": {
         "name": "web_socket",
         "sha256": "34d64019aa8e36bf9842ac014bb5d2f5586ca73df5e4d9bf5c936975cae6982c",
