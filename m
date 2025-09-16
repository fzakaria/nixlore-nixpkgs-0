From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] treewide: libmusicbrainz5 -> libmusicbrainz
Date: Tue, 16 Sep 2025 02:26:13 +0000
Message-ID: <443319.patch.bb35c2a6b7fc@nixpkgs.nixlore.dev>
In-Reply-To: <443319@nixpkgs.nixlore.dev>
References: <443319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443319/commits/bb35c2a6b7fccc90d3e02b24e76da2e3bbd7dd07
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cantata/package.nix      | 4 ++--
 pkgs/by-name/cy/cyanrip/package.nix      | 4 ++--
 pkgs/by-name/ne/nemo-preview/package.nix | 4 ++--
 pkgs/by-name/so/sound-juicer/package.nix | 4 ++--
 pkgs/kde/gear/libkcddb/default.nix       | 4 ++--
 5 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ca/cantata/package.nix b/pkgs/by-name/ca/cantata/package.nix
index 8671ce1e690f..52305fa26472 100644
--- a/pkgs/by-name/ca/cantata/package.nix
+++ b/pkgs/by-name/ca/cantata/package.nix
@@ -16,7 +16,7 @@
   withLame ? false,
   lame,
   withMusicbrainz ? false,
-  libmusicbrainz5,
+  libmusicbrainz,
 
   withTaglib ? true,
   taglib_1,
@@ -129,7 +129,7 @@ let
     {
       names = [ "MUSICBRAINZ" ];
       enable = withMusicbrainz;
-      pkgs = [ libmusicbrainz5 ];
+      pkgs = [ libmusicbrainz ];
     }
     {
       names = [ "ONLINE_SERVICES" ];
diff --git a/pkgs/by-name/cy/cyanrip/package.nix b/pkgs/by-name/cy/cyanrip/package.nix
index 2af30984eecc..0547ed7d6bf6 100644
--- a/pkgs/by-name/cy/cyanrip/package.nix
+++ b/pkgs/by-name/cy/cyanrip/package.nix
@@ -8,7 +8,7 @@
   ffmpeg-headless,
   libcdio,
   libcdio-paranoia,
-  libmusicbrainz5,
+  libmusicbrainz,
   curl,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     ffmpeg-headless
     libcdio
     libcdio-paranoia
-    libmusicbrainz5
+    libmusicbrainz
     curl
   ];
 
diff --git a/pkgs/by-name/ne/nemo-preview/package.nix b/pkgs/by-name/ne/nemo-preview/package.nix
index 83d5742af99c..84223dcf99f9 100644
--- a/pkgs/by-name/ne/nemo-preview/package.nix
+++ b/pkgs/by-name/ne/nemo-preview/package.nix
@@ -10,7 +10,7 @@
   cjs,
   gtksourceview4,
   gobject-introspection,
-  libmusicbrainz5,
+  libmusicbrainz,
   webkitgtk_4_1,
   clutter-gtk,
   clutter-gst,
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     cjs
     gtksourceview4
-    libmusicbrainz5
+    libmusicbrainz
     webkitgtk_4_1
     clutter-gtk
     clutter-gst
diff --git a/pkgs/by-name/so/sound-juicer/package.nix b/pkgs/by-name/so/sound-juicer/package.nix
index 426ee4cfaa08..b949fdf00fa0 100644
--- a/pkgs/by-name/so/sound-juicer/package.nix
+++ b/pkgs/by-name/so/sound-juicer/package.nix
@@ -14,7 +14,7 @@
   gnome,
   adwaita-icon-theme,
   gst_all_1,
-  libmusicbrainz5,
+  libmusicbrainz,
   libdiscid,
   isocodes,
   gsettings-desktop-schemas,
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     libcanberra-gtk3
     adwaita-icon-theme
     gsettings-desktop-schemas
-    libmusicbrainz5
+    libmusicbrainz
     libdiscid
     isocodes
     gst_all_1.gstreamer
diff --git a/pkgs/kde/gear/libkcddb/default.nix b/pkgs/kde/gear/libkcddb/default.nix
index fea14f50c6e3..b0fb7d408b86 100644
--- a/pkgs/kde/gear/libkcddb/default.nix
+++ b/pkgs/kde/gear/libkcddb/default.nix
@@ -1,9 +1,9 @@
 {
   mkKdeDerivation,
-  libmusicbrainz5,
+  libmusicbrainz,
 }:
 mkKdeDerivation {
   pname = "libkcddb";
 
-  extraBuildInputs = [ libmusicbrainz5 ];
+  extraBuildInputs = [ libmusicbrainz ];
 }
