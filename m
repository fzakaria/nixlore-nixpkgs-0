From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] rygel: 46.0 -> 46.1
Date: Sat, 14 Nov 2026 01:43:19 +0000
Message-ID: <587931.patch.2c98df5ded3a@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/2c98df5ded3a4db04d5e4292fd7de14ff6aeda51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/rygel/-/compare/46.0...46.1
---
 pkgs/by-name/ry/rygel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ry/rygel/package.nix b/pkgs/by-name/ry/rygel/package.nix
index 86c861a1b0b7..a766c008134b 100644
--- a/pkgs/by-name/ry/rygel/package.nix
+++ b/pkgs/by-name/ry/rygel/package.nix
@@ -39,7 +39,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rygel";
-  version = "46.0";
+  version = "46.1";
 
   # TODO: split out lib
   outputs = [
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/rygel/${lib.versions.major finalAttrs.version}/rygel-${finalAttrs.version}.tar.xz";
-    hash = "sha256-thUSyZMH4t5wgflrACQnu/I7JdWww/aujXeYyuvOSoY=";
+    hash = "sha256-bivY1Oi9BH+e62kJFx3j5sIWHw1uKXWlddCf0UZl3oY=";
   };
 
   patches = [
