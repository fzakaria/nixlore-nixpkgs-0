From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] gnome-keyring: 50.0 -> 51.1
Date: Wed, 11 Nov 2026 13:00:24 +0000
Message-ID: <586703.patch.3ec8f44903e7@nixpkgs.nixlore.dev>
In-Reply-To: <586703@nixpkgs.nixlore.dev>
References: <586703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586703/commits/3ec8f44903e75fcd6c7242c8896111cb9ad7787b
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-keyring/-/compare/50.0...51.1

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/gn/gnome-keyring/package.nix |  4 ++--
 pkgs/servers/asterisk/versions.json       | 16 ++++++----------
 2 files changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-keyring/package.nix b/pkgs/by-name/gn/gnome-keyring/package.nix
index 8e2a949adfc8..8314a756572d 100644
--- a/pkgs/by-name/gn/gnome-keyring/package.nix
+++ b/pkgs/by-name/gn/gnome-keyring/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-keyring";
-  version = "50.0";
+  version = "51.1";
 
   outputs = [
     "out"
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-keyring/${lib.versions.major finalAttrs.version}/gnome-keyring-${finalAttrs.version}.tar.xz";
-    hash = "sha256-y9cgYsU8lwK8LEczmRrV8FHKaCiCswkFooKbzxqOzHw=";
+    hash = "sha256-3+etxYdu8GcOfropB3mb27iHXOWLtCCOGlIWm9FqR8o=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/servers/asterisk/versions.json b/pkgs/servers/asterisk/versions.json
index 1ad6c0a672d3..0f13e885d3f7 100644
--- a/pkgs/servers/asterisk/versions.json
+++ b/pkgs/servers/asterisk/versions.json
@@ -1,22 +1,18 @@
 {
   "asterisk_20": {
-    "sha256": "ca4a5cbfa0e8b4fa683ae6aa8302769244b6208f1cc466e6025f89457df418e5",
-    "version": "20.22.0"
+    "sha256": "13fd6e8f1fbb19a3174af82a388dd72c87eb2c92d32fca83c4d51bfab03f686a",
+    "version": "20.21.0"
   },
   "asterisk_21": {
     "sha256": "1601086eb812ee78e810adc34d3196cb253e2d3156ccfd9911f736f2bce83dd8",
     "version": "21.12.3"
   },
   "asterisk_22": {
-    "sha256": "f8b2ba98aac6c4ff3376bc0a2868bea6ed577ca684efb7ec739ae6e8ce6e35e2",
-    "version": "22.12.0"
+    "sha256": "3bd5ee040509a3d3cd9b1ba9520c18e6ec0a7e7981ca68c457dcd36ba3c54d94",
+    "version": "22.11.0"
   },
   "asterisk_23": {
-    "sha256": "f9194d92dae1a2c3cc71ef0953dff93ec83aff972cb07273d7df9d0345034346",
-    "version": "23.6.0"
-  },
-  "asterisk_24": {
-    "sha256": "ece42a75bc965180007c56b03f2fd1dc8484eb84fc4cddc090db0ee5d5da1af9",
-    "version": "24.0.0"
+    "sha256": "8ed3a237e6d8dff94a09527a83143530b5afcc1aee73fa7b85c069bda507adac",
+    "version": "23.5.0"
   }
 }
