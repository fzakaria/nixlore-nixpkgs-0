From: "Elias Khanzada" <enzuru@thundermail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnome-mahjongg: 49.1.1 -> 51.0
Date: Fri, 18 Sep 2026 02:41:24 +0000
Message-ID: <564416.patch.cd8b8156e07b@nixpkgs.nixlore.dev>
In-Reply-To: <564416@nixpkgs.nixlore.dev>
References: <564416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564416/commits/cd8b8156e07bd268278bb08aa71987e6aa40224a
X-GitHub-Login: enzuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (model: Claude Opus 5, claude-opus-5)
---
 pkgs/by-name/gn/gnome-mahjongg/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-mahjongg/package.nix b/pkgs/by-name/gn/gnome-mahjongg/package.nix
index 05fc12f048d7..1545277bb26e 100644
--- a/pkgs/by-name/gn/gnome-mahjongg/package.nix
+++ b/pkgs/by-name/gn/gnome-mahjongg/package.nix
@@ -9,7 +9,6 @@
   libadwaita,
   librsvg,
   gettext,
-  itstool,
   libxml2,
   meson,
   ninja,
@@ -20,11 +19,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-mahjongg";
-  version = "49.1.1";
+  version = "51.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-mahjongg/${lib.versions.major finalAttrs.version}/gnome-mahjongg-${finalAttrs.version}.tar.xz";
-    hash = "sha256-6e3TGsJpi42aW+HRHGDUNFCoifh2nMoL7zOVoRpdX9E=";
+    hash = "sha256-g4moJK97Xq6S1snGLqn94VJ/iAwQ/lEkbTi+7DG4wog=";
   };
 
   nativeBuildInputs = [
@@ -34,7 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
     desktop-file-utils
     pkg-config
     libxml2
-    itstool
     gettext
     wrapGAppsHook4
     glib # for glib-compile-schemas
@@ -59,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Disassemble a pile of tiles by removing matching pairs";
     mainProgram = "gnome-mahjongg";
     teams = [ lib.teams.gnome ];
-    license = lib.licenses.gpl2Plus;
+    license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.unix;
   };
 })
