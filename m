From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_10/10]_gtranslator:_48.0_=E2=86=92_49.0?=
Date: Thu, 27 Nov 2025 13:03:48 +0000
Message-ID: <465596.patch.ed0d88956038@nixpkgs.nixlore.dev>
In-Reply-To: <465596@nixpkgs.nixlore.dev>
References: <465596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465596/commits/ed0d889560387b5e374725819629cd2b7f57d363
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gtranslator/-/compare/48.0...49.0

Changelog-Reviewed-By: Bobby Rong <rjl931189261@126.com>
(cherry picked from commit 7ee9c50b89d4c077cf518f2d0068b0d322eb9aa0)
---
 pkgs/by-name/gt/gtranslator/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gt/gtranslator/package.nix b/pkgs/by-name/gt/gtranslator/package.nix
index 75e84e533a32..c53f441603bb 100644
--- a/pkgs/by-name/gt/gtranslator/package.nix
+++ b/pkgs/by-name/gt/gtranslator/package.nix
@@ -11,7 +11,6 @@
   wrapGAppsHook4,
   libxml2,
   libadwaita,
-  libgda6,
   libsoup_3,
   libspelling,
   json-glib,
@@ -20,15 +19,16 @@
   gtksourceview5,
   gnome,
   gsettings-desktop-schemas,
+  sqlite,
 }:
 
 stdenv.mkDerivation rec {
   pname = "gtranslator";
-  version = "48.0";
+  version = "49.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.major version}/${pname}-${version}.tar.xz";
-    hash = "sha256-5468IAaiUdh5btHnK5wuU2R5c3B+ZbdNn5RSGwOSnp8=";
+    hash = "sha256-6qhWIJSdXCfBQiGfwYQoGyKdwx7qNxe1uG7ucNzcweY=";
   };
 
   nativeBuildInputs = [
@@ -47,12 +47,12 @@ stdenv.mkDerivation rec {
     gtk4
     gtksourceview5
     libadwaita
-    libgda6
     libsoup_3
     libspelling
     json-glib
     gettext
     gsettings-desktop-schemas
+    sqlite
   ];
 
   passthru = {
