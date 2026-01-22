From: "Antonio" <vozaanthony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove maintainer from packages: d3vil0p3r
Date: Thu, 22 Jan 2026 17:52:58 +0000
Message-ID: <482760.patch.68fb787ba2a3@nixpkgs.nixlore.dev>
In-Reply-To: <482760@nixpkgs.nixlore.dev>
References: <482760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482760/commits/68fb787ba2a39c1e20eac6286ad1da991550931e
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed maintainer from the package metadata.
---
 .../applications/editors/vscode/extensions/default.nix | 10 +++++-----
 .../by-name/af/afterglow-cursors-recolored/package.nix |  2 +-
 pkgs/by-name/bu/bulk_extractor/package.nix             |  2 +-
 pkgs/by-name/by/bytecode-viewer/package.nix            |  1 -
 pkgs/by-name/ca/caido/package.nix                      |  1 -
 pkgs/by-name/db/dbd/package.nix                        |  2 +-
 pkgs/by-name/dc/dc3dd/package.nix                      |  2 +-
 pkgs/by-name/dm/dmitry/package.nix                     |  2 +-
 pkgs/by-name/dn/dns2tcp/package.nix                    |  2 +-
 pkgs/by-name/ex/exe2hex/package.nix                    |  2 +-
 pkgs/by-name/ex/ext3grep/package.nix                   |  2 +-
 pkgs/by-name/fa/fairywren/package.nix                  |  2 +-
 pkgs/by-name/fu/fuchsia-cursor/package.nix             |  2 +-
 pkgs/by-name/fu/fuzzdb/package.nix                     |  2 +-
 pkgs/by-name/ga/galleta/package.nix                    |  2 +-
 pkgs/by-name/gr/gruvbox-gtk-theme/package.nix          |  1 -
 pkgs/by-name/gu/guymager/package.nix                   |  2 +-
 pkgs/by-name/ha/hashid/package.nix                     |  2 +-
 pkgs/by-name/ha/hayabusa-sec/package.nix               |  1 -
 pkgs/by-name/hb/hb-honeypot/package.nix                |  2 +-
 pkgs/by-name/ht/htb-toolkit/package.nix                |  2 +-
 pkgs/by-name/la/laudanum/package.nix                   |  2 +-
 pkgs/by-name/lb/lbd/package.nix                        |  2 +-
 pkgs/by-name/li/libbfio/package.nix                    |  2 +-
 pkgs/by-name/li/libewf-legacy/package.nix              |  2 +-
 pkgs/by-name/li/libguytools/package.nix                |  2 +-
 pkgs/by-name/ma/mac-robber/package.nix                 |  2 +-
 pkgs/by-name/ma/magicrescue/package.nix                |  2 +-
 pkgs/by-name/ma/maltego/package.nix                    |  1 -
 pkgs/by-name/ma/material-black-colors/package.nix      |  2 +-
 pkgs/by-name/ma/matrix-gtk-theme/package.nix           |  2 +-
 pkgs/by-name/mi/mimikatz/package.nix                   |  2 +-
 pkgs/by-name/mi/missidentify/package.nix               |  2 +-
 pkgs/by-name/my/myrescue/package.nix                   |  2 +-
 pkgs/by-name/nb/nbtscan/package.nix                    |  2 +-
 pkgs/by-name/ni/nightfox-gtk-theme/package.nix         |  2 +-
 pkgs/by-name/pa/pasco/package.nix                      |  2 +-
 pkgs/by-name/pd/pdfid/package.nix                      |  2 +-
 pkgs/by-name/pf/pff-tool/package.nix                   |  2 +-
 pkgs/by-name/pt/ptunnel/package.nix                    |  2 +-
 pkgs/by-name/re/recoverdm/package.nix                  |  2 +-
 pkgs/by-name/re/regripper/package.nix                  |  2 +-
 pkgs/by-name/ri/rifiuti/package.nix                    |  2 +-
 pkgs/by-name/rs/rsmangler/package.nix                  |  2 +-
 pkgs/by-name/sa/samdump2/package.nix                   |  2 +-
 pkgs/by-name/sc/scrounge-ntfs/package.nix              |  2 +-
 pkgs/by-name/sp/spooftooph/package.nix                 |  2 +-
 pkgs/by-name/sw/sweet-folders/package.nix              |  2 +-
 pkgs/by-name/sw/sweet/package.nix                      |  1 -
 pkgs/by-name/to/tokyonight-gtk-theme/package.nix       |  1 -
 pkgs/by-name/un/undbx/package.nix                      |  2 +-
 pkgs/by-name/un/unix-privesc-check/package.nix         |  2 +-
 pkgs/by-name/vi/villain/package.nix                    |  2 +-
 pkgs/by-name/we/weevely/package.nix                    |  2 +-
 pkgs/by-name/wi/wifite2/package.nix                    |  1 -
 pkgs/development/python-modules/pywebcopy/default.nix  |  2 +-
 56 files changed, 52 insertions(+), 60 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 3131b5e1f649..54d59bb9093b 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -860,7 +860,7 @@ let
           downloadPage = "https://marketplace.visualstudio.com/items?itemName=carrie999.cyberpunk-2020";
           homepage = "https://github.com/Carrie999/cyberpunk";
           license = lib.licenses.mit;
-          maintainers = [ lib.maintainers.d3vil0p3r ];
+          maintainers = [ ];
         };
       };
 
@@ -1320,7 +1320,7 @@ let
           downloadPage = "https://marketplace.visualstudio.com/items?itemName=dhedgecock.radical-vscode";
           homepage = "https://github.com/dhedgecock/radical-vscode";
           license = lib.licenses.isc;
-          maintainers = [ lib.maintainers.d3vil0p3r ];
+          maintainers = [ ];
         };
       };
 
@@ -3631,7 +3631,7 @@ let
           downloadPage = "https://marketplace.visualstudio.com/items?itemName=nur.just-black";
           homepage = "https://github.com/nurmohammed840/extension.vsix/tree/Just-Black";
           license = lib.licenses.mit;
-          maintainers = [ lib.maintainers.d3vil0p3r ];
+          maintainers = [ ];
         };
       };
 
@@ -4269,7 +4269,7 @@ let
           downloadPage = "https://marketplace.visualstudio.com/items?itemName=silofy.hackthebox";
           homepage = "https://github.com/silofy/hackthebox";
           license = lib.licenses.mit;
-          maintainers = [ lib.maintainers.d3vil0p3r ];
+          maintainers = [ ];
         };
       };
 
@@ -4700,7 +4700,7 @@ let
           downloadPage = "https://marketplace.visualstudio.com/items?itemName=thorerik.hacker-theme";
           homepage = "https://github.com/thorerik/vscode-hacker-theme";
           license = lib.licenses.mit;
-          maintainers = [ lib.maintainers.d3vil0p3r ];
+          maintainers = [ ];
         };
       };
 
diff --git a/pkgs/by-name/af/afterglow-cursors-recolored/package.nix b/pkgs/by-name/af/afterglow-cursors-recolored/package.nix
index 733c3df8c963..386c6a527eeb 100644
--- a/pkgs/by-name/af/afterglow-cursors-recolored/package.nix
+++ b/pkgs/by-name/af/afterglow-cursors-recolored/package.nix
@@ -136,7 +136,7 @@ lib.checkListOfEnum "${pname}: theme variants" availableThemeVariants themeVaria
     meta = {
       description = "Recoloring of the Afterglow Cursors x-cursor theme";
       homepage = "https://github.com/TeddyBearKilla/Afterglow-Cursors-Recolored";
-      maintainers = with lib.maintainers; [ d3vil0p3r ];
+      maintainers = [ ];
       platforms = lib.platforms.all;
       license = lib.licenses.gpl3Plus;
     };
diff --git a/pkgs/by-name/bu/bulk_extractor/package.nix b/pkgs/by-name/bu/bulk_extractor/package.nix
index e03a6105b398..46f875dce6f4 100644
--- a/pkgs/by-name/bu/bulk_extractor/package.nix
+++ b/pkgs/by-name/bu/bulk_extractor/package.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/simsong/bulk_extractor";
     downloadPage = "http://downloads.digitalcorpora.org/downloads/bulk_extractor/";
     changelog = "https://github.com/simsong/bulk_extractor/blob/${finalAttrs.src.rev}/ChangeLog";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = with lib.platforms; unix ++ windows;
     license = with lib.licenses; [
       mit
diff --git a/pkgs/by-name/by/bytecode-viewer/package.nix b/pkgs/by-name/by/bytecode-viewer/package.nix
index 7c553a22ef19..dfcbb86ecf0b 100644
--- a/pkgs/by-name/by/bytecode-viewer/package.nix
+++ b/pkgs/by-name/by/bytecode-viewer/package.nix
@@ -73,7 +73,6 @@ maven.buildMavenPackage rec {
     mainProgram = "bytecode-viewer";
     maintainers = with lib.maintainers; [
       shard7
-      d3vil0p3r
     ];
     platforms = lib.platforms.unix;
     sourceProvenance = with lib.sourceTypes; [
diff --git a/pkgs/by-name/ca/caido/package.nix b/pkgs/by-name/ca/caido/package.nix
index 1b99678389d2..fee8b0c6ade5 100644
--- a/pkgs/by-name/ca/caido/package.nix
+++ b/pkgs/by-name/ca/caido/package.nix
@@ -180,7 +180,6 @@ let
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
       octodi
-      d3vil0p3r
       blackzeshi
     ];
     platforms = [
diff --git a/pkgs/by-name/db/dbd/package.nix b/pkgs/by-name/db/dbd/package.nix
index 2905318f17ac..9ee620fc5cc0 100644
--- a/pkgs/by-name/db/dbd/package.nix
+++ b/pkgs/by-name/db/dbd/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
     description = "Netcat-clone, designed to be portable and offer strong encryption";
     mainProgram = "dbd";
     homepage = "https://github.com/gitdurandal/dbd";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl2Plus;
   };
diff --git a/pkgs/by-name/dc/dc3dd/package.nix b/pkgs/by-name/dc/dc3dd/package.nix
index af4d3241a66c..d78c6a50c13f 100644
--- a/pkgs/by-name/dc/dc3dd/package.nix
+++ b/pkgs/by-name/dc/dc3dd/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Patched version of dd that includes a number of features useful for computer forensics";
     mainProgram = "dc3dd";
     homepage = "https://sourceforge.net/projects/dc3dd/";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl3Plus; # Refer to https://sourceforge.net/p/dc3dd/code/HEAD/tree/COPYING
   };
diff --git a/pkgs/by-name/dm/dmitry/package.nix b/pkgs/by-name/dm/dmitry/package.nix
index fcde9593ba4b..29c61a5d78a4 100644
--- a/pkgs/by-name/dm/dmitry/package.nix
+++ b/pkgs/by-name/dm/dmitry/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
     description = "Deepmagic Information Gathering Tool";
     mainProgram = "dmitry";
     homepage = "https://github.com/jaygreig86/dmitry";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Plus;
   };
diff --git a/pkgs/by-name/dn/dns2tcp/package.nix b/pkgs/by-name/dn/dns2tcp/package.nix
index 1a86af2cb016..c260a6bebe0b 100644
--- a/pkgs/by-name/dn/dns2tcp/package.nix
+++ b/pkgs/by-name/dn/dns2tcp/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/alex-sector/dns2tcp";
     license = lib.licenses.gpl2Plus;
     mainProgram = "dns2tcpc";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/ex/exe2hex/package.nix b/pkgs/by-name/ex/exe2hex/package.nix
index ff0212156db7..753c4ccff5e8 100644
--- a/pkgs/by-name/ex/exe2hex/package.nix
+++ b/pkgs/by-name/ex/exe2hex/package.nix
@@ -35,6 +35,6 @@ python3Packages.buildPythonApplication {
     homepage = "https://github.com/g0tmi1k/exe2hex";
     mainProgram = "exe2hex";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ex/ext3grep/package.nix b/pkgs/by-name/ex/ext3grep/package.nix
index b7f3ad9f62dd..1cc8170abcf3 100644
--- a/pkgs/by-name/ex/ext3grep/package.nix
+++ b/pkgs/by-name/ex/ext3grep/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Tool to investigate an ext3 file system for deleted content and possibly recover it";
     mainProgram = "ext3grep";
     homepage = "https://code.google.com/archive/p/ext3grep/";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Plus;
   };
diff --git a/pkgs/by-name/fa/fairywren/package.nix b/pkgs/by-name/fa/fairywren/package.nix
index 540f108bb24c..38470a693b1d 100644
--- a/pkgs/by-name/fa/fairywren/package.nix
+++ b/pkgs/by-name/fa/fairywren/package.nix
@@ -41,7 +41,7 @@ lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants
     meta = {
       description = "FairyWren Icon Set";
       homepage = "https://gitlab.com/aiyahm/FairyWren-Icons";
-      maintainers = with lib.maintainers; [ d3vil0p3r ];
+      maintainers = [ ];
       platforms = lib.platforms.all;
       license = with lib.licenses; [ gpl3Plus ];
     };
diff --git a/pkgs/by-name/fu/fuchsia-cursor/package.nix b/pkgs/by-name/fu/fuchsia-cursor/package.nix
index fc433af8f0f1..304283285d92 100644
--- a/pkgs/by-name/fu/fuchsia-cursor/package.nix
+++ b/pkgs/by-name/fu/fuchsia-cursor/package.nix
@@ -72,7 +72,7 @@ lib.checkListOfEnum "${pname}: theme variants" [ "Fuchsia" "Fuchsia-Pop" "Fuchsi
     meta = {
       description = "First OpenSource port of FuchsiaOS's cursors for Linux and Windows";
       homepage = "https://github.com/ful1e5/fuchsia-cursor";
-      maintainers = with lib.maintainers; [ d3vil0p3r ];
+      maintainers = [ ];
       platforms = lib.platforms.all;
       license = lib.licenses.gpl3Plus;
     };
diff --git a/pkgs/by-name/fu/fuzzdb/package.nix b/pkgs/by-name/fu/fuzzdb/package.nix
index 77c8c1dc94e0..4ca1eb4cb191 100644
--- a/pkgs/by-name/fu/fuzzdb/package.nix
+++ b/pkgs/by-name/fu/fuzzdb/package.nix
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation {
     description = "Comprehensive collection of attack patterns and predictable resource names used for security testing and fuzzing application";
     homepage = "https://github.com/fuzzdb-project/fuzzdb";
     license = with lib.licenses; [ bsd3 ];
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/ga/galleta/package.nix b/pkgs/by-name/ga/galleta/package.nix
index 08986fc1cec4..2256f27637bd 100644
--- a/pkgs/by-name/ga/galleta/package.nix
+++ b/pkgs/by-name/ga/galleta/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Examine the contents of the IE's cookie files for forensic purposes";
     mainProgram = "galleta";
     homepage = "https://sourceforge.net/projects/odessa/files/Galleta";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     license = lib.licenses.bsd3;
   };
diff --git a/pkgs/by-name/gr/gruvbox-gtk-theme/package.nix b/pkgs/by-name/gr/gruvbox-gtk-theme/package.nix
index 03e4930bb289..56cb557554af 100644
--- a/pkgs/by-name/gr/gruvbox-gtk-theme/package.nix
+++ b/pkgs/by-name/gr/gruvbox-gtk-theme/package.nix
@@ -115,7 +115,6 @@ lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants lib
       platforms = lib.platforms.unix;
       maintainers = with lib.maintainers; [
         luftmensch-luftmensch
-        d3vil0p3r
       ];
     };
   }
diff --git a/pkgs/by-name/gu/guymager/package.nix b/pkgs/by-name/gu/guymager/package.nix
index 27700c07f486..60446ff51da7 100644
--- a/pkgs/by-name/gu/guymager/package.nix
+++ b/pkgs/by-name/gu/guymager/package.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Forensic imager for media acquisition";
     mainProgram = "guymager";
     homepage = "https://guymager.sourceforge.io";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.gpl2Only;
diff --git a/pkgs/by-name/ha/hashid/package.nix b/pkgs/by-name/ha/hashid/package.nix
index 122022a9fce6..a8c655016e5c 100644
--- a/pkgs/by-name/ha/hashid/package.nix
+++ b/pkgs/by-name/ha/hashid/package.nix
@@ -25,6 +25,6 @@ python3Packages.buildPythonApplication {
     homepage = "https://github.com/psypanda/hashID";
     mainProgram = "hashid";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ha/hayabusa-sec/package.nix b/pkgs/by-name/ha/hayabusa-sec/package.nix
index bc563871de4c..c349e425b990 100644
--- a/pkgs/by-name/ha/hayabusa-sec/package.nix
+++ b/pkgs/by-name/ha/hayabusa-sec/package.nix
@@ -56,7 +56,6 @@ rustPlatform.buildRustPackage {
     homepage = "https://github.com/Yamato-Security/hayabusa";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
-      d3vil0p3r
       jk
     ];
     mainProgram = "hayabusa";
diff --git a/pkgs/by-name/hb/hb-honeypot/package.nix b/pkgs/by-name/hb/hb-honeypot/package.nix
index eedda1aa1baa..a1e5e0fadf17 100644
--- a/pkgs/by-name/hb/hb-honeypot/package.nix
+++ b/pkgs/by-name/hb/hb-honeypot/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
     description = "Script that listens on TCP port 443 and responds with completely bogus SSL heartbeat responses";
     mainProgram = "hb-honeypot";
     homepage = "https://github.com/D3vil0p3r/hb-honeypot";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl3Plus;
   };
diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
index 3087e66da289..c01c7499060c 100644
--- a/pkgs/by-name/ht/htb-toolkit/package.nix
+++ b/pkgs/by-name/ht/htb-toolkit/package.nix
@@ -61,7 +61,7 @@ rustPlatform.buildRustPackage {
     description = "Play Hack The Box directly on your system";
     mainProgram = "htb-toolkit";
     homepage = "https://github.com/D3vil0p3r/htb-toolkit";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl3Plus;
   };
diff --git a/pkgs/by-name/la/laudanum/package.nix b/pkgs/by-name/la/laudanum/package.nix
index 430d83a2f314..c11009ee9918 100644
--- a/pkgs/by-name/la/laudanum/package.nix
+++ b/pkgs/by-name/la/laudanum/package.nix
@@ -25,7 +25,7 @@ stdenvNoCC.mkDerivation {
   meta = {
     description = "Collection of injectable files, designed to be used in a pentest when SQL injection flaws are found and are in multiple languages for different environments";
     homepage = "https://github.com/junk13/laudanum";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     license = lib.licenses.gpl2Plus;
   };
diff --git a/pkgs/by-name/lb/lbd/package.nix b/pkgs/by-name/lb/lbd/package.nix
index d7d319364034..29efc4fbeb2c 100644
--- a/pkgs/by-name/lb/lbd/package.nix
+++ b/pkgs/by-name/lb/lbd/package.nix
@@ -52,7 +52,7 @@ stdenvNoCC.mkDerivation {
     description = "Detect if a domain uses DNS and/or HTTP Load-Balancing";
     mainProgram = "lbd";
     homepage = "https://github.com/D3vil0p3r/lbd";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl2Plus;
   };
diff --git a/pkgs/by-name/li/libbfio/package.nix b/pkgs/by-name/li/libbfio/package.nix
index a43baf04c5a2..9641dc5474f5 100644
--- a/pkgs/by-name/li/libbfio/package.nix
+++ b/pkgs/by-name/li/libbfio/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
       gpl3Plus
       lgpl3Plus
     ];
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = with lib.platforms; unix ++ windows;
   };
 })
diff --git a/pkgs/by-name/li/libewf-legacy/package.nix b/pkgs/by-name/li/libewf-legacy/package.nix
index 97063944a33e..386142d8c30a 100644
--- a/pkgs/by-name/li/libewf-legacy/package.nix
+++ b/pkgs/by-name/li/libewf-legacy/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Legacy library for support of the Expert Witness Compression Format";
     homepage = "https://sourceforge.net/projects/libewf/";
     license = lib.licenses.lgpl3;
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/li/libguytools/package.nix b/pkgs/by-name/li/libguytools/package.nix
index b882a1eb2ab0..5cb4f6b55a55 100644
--- a/pkgs/by-name/li/libguytools/package.nix
+++ b/pkgs/by-name/li/libguytools/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Small programming toolbox";
     mainProgram = "libguytools";
     homepage = "https://libguytools.sourceforge.io";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Plus;
   };
diff --git a/pkgs/by-name/ma/mac-robber/package.nix b/pkgs/by-name/ma/mac-robber/package.nix
index 22d9e3038151..f68420ab4d02 100644
--- a/pkgs/by-name/ma/mac-robber/package.nix
+++ b/pkgs/by-name/ma/mac-robber/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Digital investigation tool that collects data from allocated files in a mounted file system";
     mainProgram = "mac-robber";
     homepage = "https://www.sleuthkit.org/mac-robber/";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl2Only;
   };
diff --git a/pkgs/by-name/ma/magicrescue/package.nix b/pkgs/by-name/ma/magicrescue/package.nix
index 6f22b33233bf..a9e110e07b74 100644
--- a/pkgs/by-name/ma/magicrescue/package.nix
+++ b/pkgs/by-name/ma/magicrescue/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation {
     description = "Find and recover deleted files on block devices";
     mainProgram = "magicrescue";
     homepage = "https://github.com/jbj/magicrescue";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl2Plus;
   };
diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
index da6d9bf30637..cf349e7ef28a 100644
--- a/pkgs/by-name/ma/maltego/package.nix
+++ b/pkgs/by-name/ma/maltego/package.nix
@@ -82,7 +82,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "maltego";
     maintainers = with lib.maintainers; [
       emilytrau
-      d3vil0p3r
     ];
     platforms = lib.platforms.unix;
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
diff --git a/pkgs/by-name/ma/material-black-colors/package.nix b/pkgs/by-name/ma/material-black-colors/package.nix
index 7d40703b3720..4412a4b73f01 100644
--- a/pkgs/by-name/ma/material-black-colors/package.nix
+++ b/pkgs/by-name/ma/material-black-colors/package.nix
@@ -63,7 +63,7 @@ lib.checkListOfEnum "${pname}: color variants" colorVariantList colorVariants
     meta = {
       description = "Material Black Colors icons";
       homepage = "https://github.com/rtlewis88/rtl88-Themes/tree/material-black-COLORS";
-      maintainers = with lib.maintainers; [ d3vil0p3r ];
+      maintainers = [ ];
       platforms = lib.platforms.all;
       license = with lib.licenses; [
         gpl3Plus
diff --git a/pkgs/by-name/ma/matrix-gtk-theme/package.nix b/pkgs/by-name/ma/matrix-gtk-theme/package.nix
index 10667e95ac77..d41a5dc22ffa 100644
--- a/pkgs/by-name/ma/matrix-gtk-theme/package.nix
+++ b/pkgs/by-name/ma/matrix-gtk-theme/package.nix
@@ -117,7 +117,7 @@ lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants lib
       description = "GTK theme based on the Matrix colour palette";
       homepage = "https://github.com/D3vil0p3r/Matrix-GTK-Theme";
       license = lib.licenses.gpl3Plus;
-      maintainers = with lib.maintainers; [ d3vil0p3r ];
+      maintainers = [ ];
       platforms = lib.platforms.unix;
     };
   }
diff --git a/pkgs/by-name/mi/mimikatz/package.nix b/pkgs/by-name/mi/mimikatz/package.nix
index 83dcbb552070..665ea7f82975 100644
--- a/pkgs/by-name/mi/mimikatz/package.nix
+++ b/pkgs/by-name/mi/mimikatz/package.nix
@@ -25,7 +25,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/gentilkiwi/mimikatz";
     description = "Little tool to play with Windows security";
     license = with lib.licenses; [ cc-by-40 ];
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
diff --git a/pkgs/by-name/mi/missidentify/package.nix b/pkgs/by-name/mi/missidentify/package.nix
index 1349d36d3ff6..713514955fec 100644
--- a/pkgs/by-name/mi/missidentify/package.nix
+++ b/pkgs/by-name/mi/missidentify/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     mainProgram = "missidentify";
     homepage = "https://missidentify.sourceforge.net";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl2Only;
   };
diff --git a/pkgs/by-name/my/myrescue/package.nix b/pkgs/by-name/my/myrescue/package.nix
index 754e7e706aef..078e5f75134d 100644
--- a/pkgs/by-name/my/myrescue/package.nix
+++ b/pkgs/by-name/my/myrescue/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Hard disk recovery tool that reads undamaged regions first";
     mainProgram = "myrescue";
     homepage = "https://myrescue.sourceforge.net";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl2Plus;
   };
diff --git a/pkgs/by-name/nb/nbtscan/package.nix b/pkgs/by-name/nb/nbtscan/package.nix
index a0a8cc57d1ee..9306ca3825b9 100644
--- a/pkgs/by-name/nb/nbtscan/package.nix
+++ b/pkgs/by-name/nb/nbtscan/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
     description = "Scan networks searching for NetBIOS information";
     mainProgram = "nbtscan";
     homepage = "https://github.com/resurrecting-open-source-projects/nbtscan";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl2Plus;
   };
diff --git a/pkgs/by-name/ni/nightfox-gtk-theme/package.nix b/pkgs/by-name/ni/nightfox-gtk-theme/package.nix
index 930b58804aff..66719dbb2fa5 100644
--- a/pkgs/by-name/ni/nightfox-gtk-theme/package.nix
+++ b/pkgs/by-name/ni/nightfox-gtk-theme/package.nix
@@ -120,6 +120,6 @@ lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants lib
       homepage = "https://github.com/Fausto-Korpsvart/Nightfox-GTK-Theme";
       license = lib.licenses.gpl3Plus;
       platforms = lib.platforms.unix;
-      maintainers = with lib.maintainers; [ d3vil0p3r ];
+      maintainers = [ ];
     };
   }
diff --git a/pkgs/by-name/pa/pasco/package.nix b/pkgs/by-name/pa/pasco/package.nix
index 75790ab39f23..5b6fbd09840b 100644
--- a/pkgs/by-name/pa/pasco/package.nix
+++ b/pkgs/by-name/pa/pasco/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Examine the contents of Internet Explorer's cache files for forensic purposes";
     mainProgram = "pasco";
     homepage = "https://sourceforge.net/projects/fast/files/Pasco/";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     license = with lib.licenses; [ bsd3 ];
   };
diff --git a/pkgs/by-name/pd/pdfid/package.nix b/pkgs/by-name/pd/pdfid/package.nix
index 1cbeee66f3d3..4f28bf6c673e 100644
--- a/pkgs/by-name/pd/pdfid/package.nix
+++ b/pkgs/by-name/pd/pdfid/package.nix
@@ -38,7 +38,7 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://blog.didierstevens.com/programs/pdf-tools/";
     license = with lib.licenses; [ free ];
     mainProgram = "pdfid";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/pf/pff-tool/package.nix b/pkgs/by-name/pf/pff-tool/package.nix
index 9b394c198bf3..c4b5345cecac 100644
--- a/pkgs/by-name/pf/pff-tool/package.nix
+++ b/pkgs/by-name/pf/pff-tool/package.nix
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Command-line tools to process PFF files";
     homepage = "https://github.com/avranju/pff-tools";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     mainProgram = "pff-cli";
   };
 })
diff --git a/pkgs/by-name/pt/ptunnel/package.nix b/pkgs/by-name/pt/ptunnel/package.nix
index e0202288717d..1b57eeedee1d 100644
--- a/pkgs/by-name/pt/ptunnel/package.nix
+++ b/pkgs/by-name/pt/ptunnel/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.cs.uit.no/~daniels/PingTunnel";
     license = lib.licenses.bsd3;
     mainProgram = "ptunnel";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/re/recoverdm/package.nix b/pkgs/by-name/re/recoverdm/package.nix
index d0f483cce617..dfd3c5b055a9 100644
--- a/pkgs/by-name/re/recoverdm/package.nix
+++ b/pkgs/by-name/re/recoverdm/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "recoverdm";
     homepage = "https://salsa.debian.org/pkg-security-team/recoverdm";
     changelog = "https://salsa.debian.org/pkg-security-team/recoverdm/-/blob/debian/master/debian/changelog";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl1Only;
   };
diff --git a/pkgs/by-name/re/regripper/package.nix b/pkgs/by-name/re/regripper/package.nix
index dee3efcc219b..97d4eb9c8ad9 100644
--- a/pkgs/by-name/re/regripper/package.nix
+++ b/pkgs/by-name/re/regripper/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation {
     description = "Open source forensic software used as a Windows Registry data extraction command line";
     mainProgram = "regripper";
     homepage = "https://github.com/keydet89/RegRipper3.0";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     license = lib.licenses.mit;
   };
diff --git a/pkgs/by-name/ri/rifiuti/package.nix b/pkgs/by-name/ri/rifiuti/package.nix
index 806015e793ed..10074e82ace6 100644
--- a/pkgs/by-name/ri/rifiuti/package.nix
+++ b/pkgs/by-name/ri/rifiuti/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Analyze Windows Recycle Bin INFO2 file";
     mainProgram = "rifiuti";
     homepage = "https://sourceforge.net/projects/odessa/files/Rifiuti";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     license = lib.licenses.bsd3;
   };
diff --git a/pkgs/by-name/rs/rsmangler/package.nix b/pkgs/by-name/rs/rsmangler/package.nix
index 31aa87e7c445..cae8e39f77d2 100644
--- a/pkgs/by-name/rs/rsmangler/package.nix
+++ b/pkgs/by-name/rs/rsmangler/package.nix
@@ -40,7 +40,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/digininja/RSMangler";
     license = lib.licenses.cc-by-sa-20;
     mainProgram = "rsmangler";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = ruby.meta.platforms;
   };
 })
diff --git a/pkgs/by-name/sa/samdump2/package.nix b/pkgs/by-name/sa/samdump2/package.nix
index c232c1fe3fdb..ab7c6fc2bf97 100644
--- a/pkgs/by-name/sa/samdump2/package.nix
+++ b/pkgs/by-name/sa/samdump2/package.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "samdump2";
     homepage = "https://sourceforge.net/projects/ophcrack/files/samdump2";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/sc/scrounge-ntfs/package.nix b/pkgs/by-name/sc/scrounge-ntfs/package.nix
index 25baefbd1fc3..c9f6d5083672 100644
--- a/pkgs/by-name/sc/scrounge-ntfs/package.nix
+++ b/pkgs/by-name/sc/scrounge-ntfs/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Data recovery program for NTFS file systems";
     mainProgram = "scrounge-ntfs";
     homepage = "http://thewalter.net/stef/software/scrounge/";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     license = lib.licenses.bsd3;
   };
diff --git a/pkgs/by-name/sp/spooftooph/package.nix b/pkgs/by-name/sp/spooftooph/package.nix
index 34f2341b7138..dc045344aec9 100644
--- a/pkgs/by-name/sp/spooftooph/package.nix
+++ b/pkgs/by-name/sp/spooftooph/package.nix
@@ -32,6 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "spooftooph";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/sw/sweet-folders/package.nix b/pkgs/by-name/sw/sweet-folders/package.nix
index bf36f3f1f789..e14084cf1f98 100644
--- a/pkgs/by-name/sw/sweet-folders/package.nix
+++ b/pkgs/by-name/sw/sweet-folders/package.nix
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation {
   meta = {
     description = "Folders icons for Sweet GTK theme";
     homepage = "https://github.com/EliverLara/Sweet-folders";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl3Plus;
   };
diff --git a/pkgs/by-name/sw/sweet/package.nix b/pkgs/by-name/sw/sweet/package.nix
index 807c2e473525..02e53789142b 100644
--- a/pkgs/by-name/sw/sweet/package.nix
+++ b/pkgs/by-name/sw/sweet/package.nix
@@ -104,7 +104,6 @@ lib.checkListOfEnum "${pname}: color variants" colorVariantList colorVariants
       license = lib.licenses.gpl3Plus;
       maintainers = with lib.maintainers; [
         fuzen
-        d3vil0p3r
       ];
       platforms = lib.platforms.unix;
     };
diff --git a/pkgs/by-name/to/tokyonight-gtk-theme/package.nix b/pkgs/by-name/to/tokyonight-gtk-theme/package.nix
index 08031e8f6c9a..9fba06147400 100644
--- a/pkgs/by-name/to/tokyonight-gtk-theme/package.nix
+++ b/pkgs/by-name/to/tokyonight-gtk-theme/package.nix
@@ -120,7 +120,6 @@ lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants lib
       license = lib.licenses.gpl3Plus;
       maintainers = with lib.maintainers; [
         garaiza-93
-        d3vil0p3r
       ];
       platforms = lib.platforms.unix;
     };
diff --git a/pkgs/by-name/un/undbx/package.nix b/pkgs/by-name/un/undbx/package.nix
index 82541764edb8..0639bbee8847 100644
--- a/pkgs/by-name/un/undbx/package.nix
+++ b/pkgs/by-name/un/undbx/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Extract e-mail messages from Outlook Express DBX files";
     homepage = "https://github.com/ZungBang/undbx";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl3Plus;
     mainProgram = "undbx";
diff --git a/pkgs/by-name/un/unix-privesc-check/package.nix b/pkgs/by-name/un/unix-privesc-check/package.nix
index e13ddd931252..11270f3465e5 100644
--- a/pkgs/by-name/un/unix-privesc-check/package.nix
+++ b/pkgs/by-name/un/unix-privesc-check/package.nix
@@ -81,7 +81,7 @@ resholve.mkDerivation rec {
     description = "Find misconfigurations that could allow local unprivilged users to escalate privileges to other users or to access local apps";
     mainProgram = "unix-privesc-check";
     homepage = "https://pentestmonkey.net/tools/audit/unix-privesc-check";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl2Plus;
   };
diff --git a/pkgs/by-name/vi/villain/package.nix b/pkgs/by-name/vi/villain/package.nix
index 6bf8494bdc2f..ff57393545ff 100644
--- a/pkgs/by-name/vi/villain/package.nix
+++ b/pkgs/by-name/vi/villain/package.nix
@@ -44,7 +44,7 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/t3l3machus/Villain";
     license = lib.licenses.cc-by-nc-nd-40;
     mainProgram = "villain";
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/we/weevely/package.nix b/pkgs/by-name/we/weevely/package.nix
index d81b3dcc74ba..3e78a04c4901 100644
--- a/pkgs/by-name/we/weevely/package.nix
+++ b/pkgs/by-name/we/weevely/package.nix
@@ -51,6 +51,6 @@ python3Packages.buildPythonApplication rec {
     mainProgram = "weevely";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/wi/wifite2/package.nix b/pkgs/by-name/wi/wifite2/package.nix
index 51ad6dc062af..41426beb1c9a 100644
--- a/pkgs/by-name/wi/wifite2/package.nix
+++ b/pkgs/by-name/wi/wifite2/package.nix
@@ -82,7 +82,6 @@ python3.pkgs.buildPythonApplication rec {
     maintainers = with lib.maintainers; [
       lassulus
       danielfullmer
-      d3vil0p3r
     ];
   };
 }
diff --git a/pkgs/development/python-modules/pywebcopy/default.nix b/pkgs/development/python-modules/pywebcopy/default.nix
index 028a78177ea9..de5fbdcd88e3 100644
--- a/pkgs/development/python-modules/pywebcopy/default.nix
+++ b/pkgs/development/python-modules/pywebcopy/default.nix
@@ -42,6 +42,6 @@ buildPythonPackage rec {
     description = "Python package for cloning complete webpages and websites to local storage";
     homepage = "https://github.com/rajatomar788/pywebcopy/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    maintainers = [ ];
   };
 }
