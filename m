From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] treewide: rename all references to xorg.fontadobe100dpi to font-adobe-100dpi
Date: Sat, 10 Jan 2026 21:52:03 +0000
Message-ID: <478832.patch.1cfccece4ed6@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/1cfccece4ed6be2417c277a881bbd2bac7e3bf10
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/x3/x3270/package.nix  | 4 ++--
 pkgs/by-name/xd/xdummy/package.nix | 3 ++-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/x3/x3270/package.nix b/pkgs/by-name/x3/x3270/package.nix
index 155546ccda5b..488d145c4488 100644
--- a/pkgs/by-name/x3/x3270/package.nix
+++ b/pkgs/by-name/x3/x3270/package.nix
@@ -11,7 +11,7 @@
   libXmu,
   bdftopcf,
   mkfontscale,
-  fontadobe100dpi,
+  font-adobe-100dpi,
   fontadobeutopia100dpi,
   fontbh100dpi,
   fontbhlucidatypewriter100dpi,
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXmu
     bdftopcf
     mkfontscale
-    fontadobe100dpi
+    font-adobe-100dpi
     fontadobeutopia100dpi
     fontbh100dpi
     fontbhlucidatypewriter100dpi
diff --git a/pkgs/by-name/xd/xdummy/package.nix b/pkgs/by-name/xd/xdummy/package.nix
index d9c27616e29b..d8b5546fa982 100644
--- a/pkgs/by-name/xd/xdummy/package.nix
+++ b/pkgs/by-name/xd/xdummy/package.nix
@@ -2,6 +2,7 @@
   writeText,
   writeScriptBin,
   xorg,
+  font-adobe-100dpi,
   xkeyboard_config,
   runtimeShell,
   unfreeFonts ? false,
@@ -30,7 +31,7 @@ let
       ModulePath "${xorg.xf86videodummy}/lib/xorg/modules"
       XkbDir "${xkeyboard_config}/share/X11/xkb"
       FontPath "${xorg.fontadobe75dpi}/share/fonts/X11/75dpi"
-      FontPath "${xorg.fontadobe100dpi}/share/fonts/X11/100dpi"
+      FontPath "${font-adobe-100dpi}/share/fonts/X11/100dpi"
       FontPath "${xorg.fontmiscmisc}/share/fonts/X11/misc"
       FontPath "${xorg.fontcursormisc}/share/fonts/X11/misc"
     ${lib.optionalString unfreeFonts ''
