From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] treewide: rename all references to xorg.fontbhlucidatypewriter100dpi to font-bh-lucidatypewriter-100dpi
Date: Sat, 10 Jan 2026 21:52:08 +0000
Message-ID: <478832.patch.a00e1f8d69f2@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/a00e1f8d69f227b2c4d92f2cd994f39b41f9c056
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/x3/x3270/package.nix   | 4 ++--
 pkgs/by-name/xd/xdummy/package.nix  | 3 ++-
 pkgs/by-name/xq/xquartz/package.nix | 3 ++-
 3 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/x3/x3270/package.nix b/pkgs/by-name/x3/x3270/package.nix
index 6b64428b11e7..a630bb845422 100644
--- a/pkgs/by-name/x3/x3270/package.nix
+++ b/pkgs/by-name/x3/x3270/package.nix
@@ -14,7 +14,7 @@
   font-adobe-100dpi,
   font-adobe-utopia-100dpi,
   font-bh-100dpi,
-  fontbhlucidatypewriter100dpi,
+  font-bh-lucidatypewriter-100dpi,
   fontbitstream100dpi,
   tcl,
   ncurses,
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     font-adobe-100dpi
     font-adobe-utopia-100dpi
     font-bh-100dpi
-    fontbhlucidatypewriter100dpi
+    font-bh-lucidatypewriter-100dpi
     fontbitstream100dpi
     tcl
     ncurses
diff --git a/pkgs/by-name/xd/xdummy/package.nix b/pkgs/by-name/xd/xdummy/package.nix
index d36b46a15963..0a0f75d59b8e 100644
--- a/pkgs/by-name/xd/xdummy/package.nix
+++ b/pkgs/by-name/xd/xdummy/package.nix
@@ -2,6 +2,7 @@
   writeText,
   writeScriptBin,
   xorg,
+  font-bh-lucidatypewriter-100dpi,
   font-bh-100dpi,
   font-adobe-75dpi,
   font-adobe-100dpi,
@@ -38,7 +39,7 @@ let
       FontPath "${xorg.fontcursormisc}/share/fonts/X11/misc"
     ${lib.optionalString unfreeFonts ''
       FontPath "${xorg.fontbhlucidatypewriter75dpi}/share/fonts/X11/75dpi"
-      FontPath "${xorg.fontbhlucidatypewriter100dpi}/share/fonts/X11/100dpi"
+      FontPath "${font-bh-lucidatypewriter-100dpi}/share/fonts/X11/100dpi"
       FontPath "${font-bh-100dpi}/share/fonts/X11/100dpi"
     ''}
     EndSection
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 57a0104a47f8..44b7f784ae9d 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  font-bh-lucidatypewriter-100dpi,
   font-bh-100dpi,
   xwud,
   xwininfo,
@@ -132,7 +133,7 @@ let
     xorg.fontcursormisc
   ]
   ++ lib.optionals unfreeFonts [
-    xorg.fontbhlucidatypewriter100dpi
+    font-bh-lucidatypewriter-100dpi
     xorg.fontbhlucidatypewriter75dpi
     font-bh-100dpi
   ]
