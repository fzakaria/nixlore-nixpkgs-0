From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] gnome-autoar: 0.4.5 -> 0.5.2
Date: Thu, 03 Sep 2026 11:48:51 +0000
Message-ID: <559510.patch.77518980cbd8@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/77518980cbd8dd7f7793df753d8612f41c05d4e3
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-autoar/-/compare/0.4.5...0.5.2
---
 pkgs/by-name/gn/gnome-autoar/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-autoar/package.nix b/pkgs/by-name/gn/gnome-autoar/package.nix
index ec5de715b8c2..bfa6d4f8d0fe 100644
--- a/pkgs/by-name/gn/gnome-autoar/package.nix
+++ b/pkgs/by-name/gn/gnome-autoar/package.nix
@@ -6,7 +6,6 @@
   ninja,
   pkg-config,
   gnome,
-  gtk3,
   glib,
   gobject-introspection,
   libarchive,
@@ -15,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-autoar";
-  version = "0.4.5";
+  version = "0.5.2";
 
   outputs = [
     "out"
@@ -24,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-autoar/${lib.versions.majorMinor finalAttrs.version}/gnome-autoar-${finalAttrs.version}.tar.xz";
-    hash = "sha256-g4xTBvw4v6ovI6viQmL0vxV3HjMD+13LdPW5x6YV2r4=";
+    hash = "sha256-bCC9Fsh6uhWGnlZERCRIH2MqwwKYmiA+jOTcxz3qM6U=";
   };
 
   nativeBuildInputs = [
@@ -35,10 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
     vala
   ];
 
-  buildInputs = [
-    gtk3
-  ];
-
   propagatedBuildInputs = [
     libarchive
     glib
