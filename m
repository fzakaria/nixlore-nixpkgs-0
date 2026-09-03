From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] glib-networking: 2.90.alpha -> 2.90.0
Date: Thu, 03 Sep 2026 11:49:56 +0000
Message-ID: <559510.patch.cacecdf4270b@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/cacecdf4270b4809ceb4565b2be4af35b75ef9e9
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/glib-networking/-/compare/2.90.alpha...2.90.0
---
 pkgs/by-name/gl/glib-networking/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glib-networking/package.nix b/pkgs/by-name/gl/glib-networking/package.nix
index 8a9b6bba0564..b3c38f6efc89 100644
--- a/pkgs/by-name/gl/glib-networking/package.nix
+++ b/pkgs/by-name/gl/glib-networking/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "glib-networking";
-  version = "2.90.alpha";
+  version = "2.90.0";
 
   outputs = [
     "out"
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/glib-networking/${lib.versions.majorMinor finalAttrs.version}/glib-networking-${finalAttrs.version}.tar.xz";
-    hash = "sha256-vn+8KasRzZCmqhqCUkdFzYgzFjC5pkQyOluQf3k/38M=";
+    hash = "sha256-g6dePZw2tm7obTKBwvyZeBYQGWilEmujIrKsuadN2MA=";
   };
 
   patches = [
