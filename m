From: "William Huebner" <wilhueb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plezy: 2.21.0 -> 2.22.0
Date: Wed, 30 Sep 2026 03:19:01 +0000
Message-ID: <568479.patch.850ffb68bf6e@nixpkgs.nixlore.dev>
In-Reply-To: <568479@nixpkgs.nixlore.dev>
References: <568479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568479/commits/850ffb68bf6ece4be002f03cfed4805f2ad333c3
X-GitHub-Login: wthueb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/edde746/plezy/releases/tag/2.22.0
---
 pkgs/by-name/pl/plezy/git-hashes.json   | 2 +-
 pkgs/by-name/pl/plezy/package.nix       | 6 +++---
 pkgs/by-name/pl/plezy/pubspec.lock.json | 4 ++--
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pl/plezy/git-hashes.json b/pkgs/by-name/pl/plezy/git-hashes.json
index 1b4e922a1a3d..102b5d3841f7 100644
--- a/pkgs/by-name/pl/plezy/git-hashes.json
+++ b/pkgs/by-name/pl/plezy/git-hashes.json
@@ -3,7 +3,7 @@
   "auto_updater_macos": "sha256-787cMkeT2BlfwVcy4y46XkWioNqLKJgQ/CCxQvERa+A=",
   "auto_updater_platform_interface": "sha256-787cMkeT2BlfwVcy4y46XkWioNqLKJgQ/CCxQvERa+A=",
   "auto_updater_windows": "sha256-787cMkeT2BlfwVcy4y46XkWioNqLKJgQ/CCxQvERa+A=",
-  "background_downloader": "sha256-a+sLpjT1oDuvqQL6hD6F4isPsn5X3RTXm0cOUP/HT4k=",
+  "background_downloader": "sha256-gPzahfEUpCtE21D9DlZeLGqfV7fBdcVFAN0uBETEz4A=",
   "connectivity_plus": "sha256-sVUG5/6GF0Eu47BgUCkgbGi8w1ip5o0yQS00NnNjAGs=",
   "os_media_controls": "sha256-cNNTqIVJy9Yo7IrBAbIQFngOCT6ccWnOHVti7B/5jsQ="
 }
diff --git a/pkgs/by-name/pl/plezy/package.nix b/pkgs/by-name/pl/plezy/package.nix
index c35dc211f1f3..141bb1b566b1 100644
--- a/pkgs/by-name/pl/plezy/package.nix
+++ b/pkgs/by-name/pl/plezy/package.nix
@@ -24,13 +24,13 @@
 }:
 let
   pname = "plezy";
-  version = "2.21.0";
+  version = "2.22.0";
 
   src = fetchFromGitHub {
     owner = "edde746";
     repo = "plezy";
     tag = version;
-    hash = "sha256-X5EoRR65TE+LoaKksu5+F++IUBCPtyJXavprMFO4+iY=";
+    hash = "sha256-UPjZMmXpow8VUakRm3IsN52I3bZrdk1h8kyNkbIEHn4=";
   };
 
   simdutf = fetchurl {
@@ -141,7 +141,7 @@ let
 
     src = fetchurl {
       url = "https://github.com/edde746/plezy/releases/download/${version}/plezy-macos.dmg";
-      hash = "sha256-jM4qKLT1szelq6yggbOLwyn8s3iN/gkpKIb1gsCionI=";
+      hash = "sha256-4YAoKfRybEjjj4vW53tUTq3r4XOI9y0M3T409/8tcg8=";
     };
 
     nativeBuildInputs = [
diff --git a/pkgs/by-name/pl/plezy/pubspec.lock.json b/pkgs/by-name/pl/plezy/pubspec.lock.json
index 28af9abca46f..8502760f8abc 100644
--- a/pkgs/by-name/pl/plezy/pubspec.lock.json
+++ b/pkgs/by-name/pl/plezy/pubspec.lock.json
@@ -128,8 +128,8 @@
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "1bcc9978e9b5e503dd08176cc423cfabee703761",
-        "resolved-ref": "1bcc9978e9b5e503dd08176cc423cfabee703761",
+        "ref": "7f500a1ed64fdef0173e1a69548e898b0d23c581",
+        "resolved-ref": "7f500a1ed64fdef0173e1a69548e898b0d23c581",
         "url": "https://github.com/edde746/background_downloader"
       },
       "source": "git",
