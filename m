From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polari: 49.0 -> 50.0
Date: Mon, 01 Jun 2026 16:47:53 +0000
Message-ID: <526783.patch.0d240f542ef6@nixpkgs.nixlore.dev>
In-Reply-To: <526783@nixpkgs.nixlore.dev>
References: <526783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526783/commits/0d240f542ef6fb017b375d0ce012bbcd7a5aafc0
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.gnome.org/GNOME/polari/-/blob/50.0/NEWS

diff: https://gitlab.gnome.org/GNOME/polari/-/compare/49.0...50.0
---
 pkgs/by-name/po/polari/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/po/polari/package.nix b/pkgs/by-name/po/polari/package.nix
index 9f9fc64569e5..ae655b33e46a 100644
--- a/pkgs/by-name/po/polari/package.nix
+++ b/pkgs/by-name/po/polari/package.nix
@@ -17,12 +17,11 @@
   gtk4,
   tinysparql,
   libadwaita,
-  gtk3,
   glib,
   glib-networking,
   libsecret,
   libsoup_3,
-  webkitgtk_4_1,
+  webkitgtk_6_0,
   gobject-introspection,
   gnome,
   wrapGAppsHook4,
@@ -32,11 +31,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "polari";
-  version = "49.0";
+  version = "50.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/polari/${lib.versions.major finalAttrs.version}/polari-${finalAttrs.version}.tar.xz";
-    hash = "sha256-UmJv3jkJkhrFhsxMwQ8w8SOq9hVaF374hhyg5V1t6FA=";
+    hash = "sha256-pSiWuSZHJf19WtCOYp10r6ZKNOT2PnP2ELl87TblZ9s=";
   };
 
   patches = [
@@ -88,7 +87,6 @@ stdenv.mkDerivation (finalAttrs: {
     gtk4
     tinysparql
     libadwaita
-    gtk3 # for thumbnailer
     glib
     glib-networking
     gsettings-desktop-schemas
@@ -98,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     gdk-pixbuf
     libsecret
     libsoup_3
-    webkitgtk_4_1 # for thumbnailer
+    webkitgtk_6_0 # for thumbnailer
   ];
 
   postFixup = ''
