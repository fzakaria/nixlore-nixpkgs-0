From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] sushi: 51.0 -> 51.2
Date: Sat, 14 Nov 2026 01:43:20 +0000
Message-ID: <587931.patch.0773e87c1083@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/0773e87c1083e6e944b1159a4ecbf724c6fc5c83
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/sushi/-/compare/51.0...51.2
---
 pkgs/by-name/su/sushi/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/sushi/package.nix b/pkgs/by-name/su/sushi/package.nix
index 49b90349e7da..c189ce5c256f 100644
--- a/pkgs/by-name/su/sushi/package.nix
+++ b/pkgs/by-name/su/sushi/package.nix
@@ -24,15 +24,16 @@
   libglycin,
   libglycin-gtk4,
   glycin-loaders,
+  python3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sushi";
-  version = "51.0";
+  version = "51.2";
 
   src = fetchurl {
     url = "mirror://gnome/sources/sushi/${lib.versions.major finalAttrs.version}/sushi-${finalAttrs.version}.tar.xz";
-    hash = "sha256-1BsbnmQP2UmJW/DocRQySet7qjjtS6Zm27JCf7vJ6aU=";
+    hash = "sha256-kowBVb1WZAmL201ZGAbnDoIZpLZr9GyVOC9yWJ5Omm4=";
   };
 
   nativeBuildInputs = [
@@ -42,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     gobject-introspection
     blueprint-compiler
+    python3
     wrapGAppsHook4
   ];
 
