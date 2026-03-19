From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_024/100]_gnome-clocks:_49.0_=E2=86=92_50.0?=
Date: Thu, 19 Mar 2026 11:26:08 +0000
Message-ID: <501286.patch.7c07fa9f0cd8@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286/commits/7c07fa9f0cd882bb5ef2534cc9b7360a95417af2
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-clocks/-/compare/49.0...50.0
---
 pkgs/by-name/gn/gnome-clocks/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-clocks/package.nix b/pkgs/by-name/gn/gnome-clocks/package.nix
index ed0b223c66dd..bb49f1bc8bd1 100644
--- a/pkgs/by-name/gn/gnome-clocks/package.nix
+++ b/pkgs/by-name/gn/gnome-clocks/package.nix
@@ -20,21 +20,24 @@
   gdk-pixbuf,
   geoclue2,
   gst_all_1,
+  icu,
   libgweather,
   libadwaita,
+  vorbis-tools,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-clocks";
-  version = "49.0";
+  version = "50.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-clocks/${lib.versions.major finalAttrs.version}/gnome-clocks-${finalAttrs.version}.tar.xz";
-    hash = "sha256-v3aRXypJLooFkv5As1NGWTqjnk5ogdYXbg79h3HU5vo=";
+    hash = "sha256-vxZ/f0T08vtCTUcWZSybofKeFuSQceJqG7gz+NznlMY=";
   };
 
   nativeBuildInputs = [
     vala
+    vorbis-tools
     meson
     ninja
     pkg-config
@@ -53,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     gnome-desktop
     geocode-glib_2
     geoclue2
+    icu
     libgweather
     libadwaita
   ]
