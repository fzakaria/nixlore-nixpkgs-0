From: "William Huebner" <wilhueb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plezy: 2.22.0 -> 2.23.0
Date: Sun, 11 Oct 2026 20:41:18 +0000
Message-ID: <572956.patch.f930d2f4292e@nixpkgs.nixlore.dev>
In-Reply-To: <572956@nixpkgs.nixlore.dev>
References: <572956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572956/commits/f930d2f4292e9b3b927e19689c9b7f3a2d4cab72
X-GitHub-Login: wthueb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/edde746/plezy/releases/tag/2.23.0
---
 pkgs/by-name/pl/plezy/git-hashes.json   |  2 +-
 pkgs/by-name/pl/plezy/package.nix       |  6 +++---
 pkgs/by-name/pl/plezy/pubspec.lock.json | 12 ++++++------
 3 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pl/plezy/git-hashes.json b/pkgs/by-name/pl/plezy/git-hashes.json
index 102b5d3841f7..c5762a7736b0 100644
--- a/pkgs/by-name/pl/plezy/git-hashes.json
+++ b/pkgs/by-name/pl/plezy/git-hashes.json
@@ -3,7 +3,7 @@
   "auto_updater_macos": "sha256-787cMkeT2BlfwVcy4y46XkWioNqLKJgQ/CCxQvERa+A=",
   "auto_updater_platform_interface": "sha256-787cMkeT2BlfwVcy4y46XkWioNqLKJgQ/CCxQvERa+A=",
   "auto_updater_windows": "sha256-787cMkeT2BlfwVcy4y46XkWioNqLKJgQ/CCxQvERa+A=",
-  "background_downloader": "sha256-gPzahfEUpCtE21D9DlZeLGqfV7fBdcVFAN0uBETEz4A=",
+  "background_downloader": "sha256-lPoyoEJOQQJ2wqUYGda1NJ/urAeHJZjqHsoLy7ttSR8=",
   "connectivity_plus": "sha256-sVUG5/6GF0Eu47BgUCkgbGi8w1ip5o0yQS00NnNjAGs=",
   "os_media_controls": "sha256-cNNTqIVJy9Yo7IrBAbIQFngOCT6ccWnOHVti7B/5jsQ="
 }
diff --git a/pkgs/by-name/pl/plezy/package.nix b/pkgs/by-name/pl/plezy/package.nix
index 141bb1b566b1..2bddd38527cc 100644
--- a/pkgs/by-name/pl/plezy/package.nix
+++ b/pkgs/by-name/pl/plezy/package.nix
@@ -24,13 +24,13 @@
 }:
 let
   pname = "plezy";
-  version = "2.22.0";
+  version = "2.23.0";
 
   src = fetchFromGitHub {
     owner = "edde746";
     repo = "plezy";
     tag = version;
-    hash = "sha256-UPjZMmXpow8VUakRm3IsN52I3bZrdk1h8kyNkbIEHn4=";
+    hash = "sha256-SpVpEWJL1v3HbArU995GTsdOPBbxuPTVxEZ9/4Sud+o=";
   };
 
   simdutf = fetchurl {
@@ -141,7 +141,7 @@ let
 
     src = fetchurl {
       url = "https://github.com/edde746/plezy/releases/download/${version}/plezy-macos.dmg";
-      hash = "sha256-4YAoKfRybEjjj4vW53tUTq3r4XOI9y0M3T409/8tcg8=";
+      hash = "sha256-6s3PZZ4jbD4oVY/KkSsj4HBIbl9vxEeJ8o6gSbXojpQ=";
     };
 
     nativeBuildInputs = [
diff --git a/pkgs/by-name/pl/plezy/pubspec.lock.json b/pkgs/by-name/pl/plezy/pubspec.lock.json
index 8502760f8abc..e4604572d5a5 100644
--- a/pkgs/by-name/pl/plezy/pubspec.lock.json
+++ b/pkgs/by-name/pl/plezy/pubspec.lock.json
@@ -128,8 +128,8 @@
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "7f500a1ed64fdef0173e1a69548e898b0d23c581",
-        "resolved-ref": "7f500a1ed64fdef0173e1a69548e898b0d23c581",
+        "ref": "ebdf69a7bdd03d410bfdfc700add08eed0de161d",
+        "resolved-ref": "ebdf69a7bdd03d410bfdfc700add08eed0de161d",
         "url": "https://github.com/edde746/background_downloader"
       },
       "source": "git",
@@ -390,11 +390,11 @@
       "dependency": "direct main",
       "description": {
         "name": "dart_discord_presence",
-        "sha256": "6860826f809517d354e2af14e504e46809afde11c43ff3685c7438073d226211",
+        "sha256": "8b1c4b4a75e14e090292a2cb53bc5c205d5f03d6cf43d8386a49ed704f7a99bb",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.0"
+      "version": "1.2.1"
     },
     "dart_style": {
       "dependency": "transitive",
@@ -1787,11 +1787,11 @@
       "dependency": "direct main",
       "description": {
         "name": "win_http",
-        "sha256": "ebc4d37e2c0e6800cc200e40d289d3bac22fc17d40fce3ae7909d49a20da77bc",
+        "sha256": "82a9270dccdffcda42e162e036079f522fec319227d18c9049cfa7a4f958408f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.2"
+      "version": "0.2.3"
     },
     "window_manager": {
       "dependency": "direct main",
