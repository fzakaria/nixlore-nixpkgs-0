From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redshift, setxkbmap, iceauth, xlsclients, font-cursor-misc, font-misc-misc, sound-theme-freedesktop, mtools: add kamadorueda to maintainers
Date: Sun, 18 Oct 2026 08:24:29 +0000
Message-ID: <575524.patch.a57f277ad1c7@nixpkgs.nixlore.dev>
In-Reply-To: <575524@nixpkgs.nixlore.dev>
References: <575524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575524/commits/a57f277ad1c705abf411de5484429e336a0dfa23
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gammastep keeps its own maintainers and no longer inherits the ones of redshift.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/applications/misc/redshift/default.nix         | 4 ++--
 pkgs/by-name/fo/font-cursor-misc/package.nix        | 2 +-
 pkgs/by-name/fo/font-misc-misc/package.nix          | 2 +-
 pkgs/by-name/ic/iceauth/package.nix                 | 2 +-
 pkgs/by-name/mt/mtools/package.nix                  | 5 ++++-
 pkgs/by-name/se/setxkbmap/package.nix               | 2 +-
 pkgs/by-name/so/sound-theme-freedesktop/package.nix | 1 +
 pkgs/by-name/xl/xlsclients/package.nix              | 2 +-
 8 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
index 2be33bf0e09f..470d375a1698 100644
--- a/pkgs/applications/misc/redshift/default.nix
+++ b/pkgs/applications/misc/redshift/default.nix
@@ -158,7 +158,7 @@ rec {
       homepage = "http://jonls.dk/redshift";
       platforms = lib.platforms.unix;
       mainProgram = "redshift";
-      maintainers = [ ];
+      maintainers = [ lib.maintainers.kamadorueda ];
     };
   };
 
@@ -177,7 +177,7 @@ rec {
       longDescription = "Gammastep" + lib.removePrefix "Redshift" redshift.meta.longDescription;
       homepage = "https://gitlab.com/chinstrap/gammastep";
       mainProgram = "gammastep";
-      maintainers = with lib.maintainers; [ acidbong ] ++ redshift.meta.maintainers;
+      maintainers = with lib.maintainers; [ acidbong ];
     };
   };
 }
diff --git a/pkgs/by-name/fo/font-cursor-misc/package.nix b/pkgs/by-name/fo/font-cursor-misc/package.nix
index a25a3e2277ac..1f019f73a92d 100644
--- a/pkgs/by-name/fo/font-cursor-misc/package.nix
+++ b/pkgs/by-name/fo/font-cursor-misc/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.freedesktop.org/xorg/font/cursor-misc";
     # "These ""glyphs"" are unencumbered"
     license = lib.licenses.publicDomain;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.kamadorueda ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/fo/font-misc-misc/package.nix b/pkgs/by-name/fo/font-misc-misc/package.nix
index 84cd9d1a1abc..21be9e0b8995 100644
--- a/pkgs/by-name/fo/font-misc-misc/package.nix
+++ b/pkgs/by-name/fo/font-misc-misc/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Misc pcf fonts in different sizes";
     homepage = "https://gitlab.freedesktop.org/xorg/font/misc-misc";
     license = lib.licenses.publicDomain;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.kamadorueda ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/ic/iceauth/package.nix b/pkgs/by-name/ic/iceauth/package.nix
index fa0f0834a69b..f3d6c7729b6e 100644
--- a/pkgs/by-name/ic/iceauth/package.nix
+++ b/pkgs/by-name/ic/iceauth/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.freedesktop.org/xorg/app/iceauth";
     license = lib.licenses.mitOpenGroup;
     mainProgram = "iceauth";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.kamadorueda ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/mt/mtools/package.nix b/pkgs/by-name/mt/mtools/package.nix
index e17bd27222b3..b12746e90c4d 100644
--- a/pkgs/by-name/mt/mtools/package.nix
+++ b/pkgs/by-name/mt/mtools/package.nix
@@ -38,6 +38,9 @@ stdenv.mkDerivation (finalAttrs: {
       lib.licenses.gpl3Plus
       lib.licenses.fdl13Plus
     ];
-    maintainers = [ lib.maintainers.quantenzitrone ];
+    maintainers = with lib.maintainers; [
+      quantenzitrone
+      kamadorueda
+    ];
   };
 })
diff --git a/pkgs/by-name/se/setxkbmap/package.nix b/pkgs/by-name/se/setxkbmap/package.nix
index 4e06324a4c74..eaff32110fd3 100644
--- a/pkgs/by-name/se/setxkbmap/package.nix
+++ b/pkgs/by-name/se/setxkbmap/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.freedesktop.org/xorg/app/setxkbmap";
     license = lib.licenses.hpnd;
     mainProgram = "setxkbmap";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.kamadorueda ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/so/sound-theme-freedesktop/package.nix b/pkgs/by-name/so/sound-theme-freedesktop/package.nix
index 759532f4b53c..965a485d7bdd 100644
--- a/pkgs/by-name/so/sound-theme-freedesktop/package.nix
+++ b/pkgs/by-name/so/sound-theme-freedesktop/package.nix
@@ -27,5 +27,6 @@ stdenv.mkDerivation (finalAttrs: {
       gpl2Plus
     ];
     platforms = with lib.platforms; unix;
+    maintainers = [ lib.maintainers.kamadorueda ];
   };
 })
diff --git a/pkgs/by-name/xl/xlsclients/package.nix b/pkgs/by-name/xl/xlsclients/package.nix
index 84c151c49d0b..7fa239abacab 100644
--- a/pkgs/by-name/xl/xlsclients/package.nix
+++ b/pkgs/by-name/xl/xlsclients/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
       mit
     ];
     mainProgram = "xlsclients";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.kamadorueda ];
     platforms = lib.platforms.unix;
   };
 })
