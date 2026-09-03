From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] gnome-software: 50.3 -> 51.rc
Date: Thu, 03 Sep 2026 11:49:07 +0000
Message-ID: <559510.patch.b70657400d53@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/b70657400d5362de42e5b1e2c1ae756c2777b83d
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-software/-/compare/50.3...51.rc
---
 pkgs/by-name/gn/gnome-software/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-software/package.nix b/pkgs/by-name/gn/gnome-software/package.nix
index b66d27c741bc..97c20ebcc57c 100644
--- a/pkgs/by-name/gn/gnome-software/package.nix
+++ b/pkgs/by-name/gn/gnome-software/package.nix
@@ -31,6 +31,7 @@
   malcontent,
   json-glib,
   glib-networking,
+  glib-testing,
   libsecret,
   valgrind-light,
   docbook-xsl-nons,
@@ -48,11 +49,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-software";
-  version = "50.3";
+  version = "51.rc";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-software/${lib.versions.major finalAttrs.version}/gnome-software-${finalAttrs.version}.tar.xz";
-    hash = "sha256-sTGOaPArs5AvzY+QTVbwP1NOpQmPZeTGu5wskk2n+CM=";
+    hash = "sha256-EOIAWJus1VESHU6AUXTnsCcUlaFliRef1Nu1Bzjy6Tc=";
   };
 
   patches = [
@@ -82,6 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk4
     glib
     glib-networking
+    glib-testing
     packagekit
     appstream
     libsoup_3
