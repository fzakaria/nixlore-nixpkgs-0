From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove dtzWill
Date: Thu, 25 Dec 2025 23:14:12 +0000
Message-ID: <474212.patch.9a04427f2c89@nixpkgs.nixlore.dev>
In-Reply-To: <474212@nixpkgs.nixlore.dev>
References: <474212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474212/commits/9a04427f2c899193a8f48cefd5dd025e7015158c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Totally inactive on GitHub since August 2024.
---
 maintainers/maintainer-list.nix                  | 7 -------
 nixos/modules/services/misc/novacomd.nix         | 2 +-
 nixos/modules/services/networking/iwd.nix        | 2 +-
 nixos/tests/novacomd.nix                         | 5 +----
 pkgs/applications/misc/diff-pdf/default.nix      | 2 +-
 pkgs/by-name/az/azpainter/package.nix            | 2 +-
 pkgs/by-name/ba/bashplotlib/package.nix          | 2 +-
 pkgs/by-name/bi/bibclean/package.nix             | 2 +-
 pkgs/by-name/bi/biblatex-check/package.nix       | 2 +-
 pkgs/by-name/ch/chelf/package.nix                | 2 +-
 pkgs/by-name/cr/crex/package.nix                 | 2 +-
 pkgs/by-name/de/dedup/package.nix                | 2 +-
 pkgs/by-name/dy/dyncall/package.nix              | 2 +-
 pkgs/by-name/el/ell/package.nix                  | 1 -
 pkgs/by-name/he/health-check/package.nix         | 2 +-
 pkgs/by-name/iw/iwd/package.nix                  | 1 -
 pkgs/by-name/lc/lcdf-typetools/package.nix       | 2 +-
 pkgs/by-name/ld/ldns/package.nix                 | 2 +-
 pkgs/by-name/le/less/package.nix                 | 2 --
 pkgs/by-name/li/light/package.nix                | 1 -
 pkgs/by-name/mu/musl/package.nix                 | 1 -
 pkgs/by-name/nu/numatop/package.nix              | 2 +-
 pkgs/by-name/po/power-calibrate/package.nix      | 2 +-
 pkgs/by-name/rw/rw/package.nix                   | 2 +-
 pkgs/by-name/sa/samurai/package.nix              | 2 +-
 pkgs/by-name/tx/txr/package.nix                  | 4 +---
 pkgs/by-name/vi/vivid/package.nix                | 2 +-
 pkgs/by-name/xb/xbps/package.nix                 | 2 +-
 pkgs/by-name/xl/xlayoutdisplay/package.nix       | 2 +-
 pkgs/by-name/xt/xtruss/package.nix               | 2 +-
 pkgs/development/libraries/readline/8.3.nix      | 2 +-
 pkgs/development/libraries/sqlite/sqlar.nix      | 2 +-
 pkgs/development/tools/analysis/rizin/cutter.nix | 5 +----
 pkgs/development/tools/minizinc/ide.nix          | 2 +-
 pkgs/os-specific/linux/fwts/module.nix           | 2 +-
 pkgs/tools/misc/birdfont/default.nix             | 2 +-
 pkgs/tools/misc/birdfont/xmlbird.nix             | 2 +-
 37 files changed, 31 insertions(+), 52 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a6f73790d8b3..b7ed26d679b6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7182,13 +7182,6 @@
     name = "Tom van Dijk";
     keys = [ { fingerprint = "D044 F07B 8863 B681 26BD  79FE 7A98 4C82 07AD BA51"; } ];
   };
-  dtzWill = {
-    email = "w@wdtz.org";
-    github = "dtzWill";
-    githubId = 817330;
-    name = "Will Dietz";
-    keys = [ { fingerprint = "389A 78CB CD88 5E0C 4701  DEB9 FD42 C7D0 D414 94C8"; } ];
-  };
   dudeofawesome = {
     email = "tourist-04.iced@icloud.com";
     github = "dudeofawesome";
diff --git a/nixos/modules/services/misc/novacomd.nix b/nixos/modules/services/misc/novacomd.nix
index c8c13df0b6cd..29b5dcee225b 100644
--- a/nixos/modules/services/misc/novacomd.nix
+++ b/nixos/modules/services/misc/novacomd.nix
@@ -30,5 +30,5 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ dtzWill ];
+  meta.maintainers = [ ];
 }
diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
index 32ebf4a859ab..cf8ff650eea0 100644
--- a/nixos/modules/services/networking/iwd.nix
+++ b/nixos/modules/services/networking/iwd.nix
@@ -92,5 +92,5 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ dtzWill ];
+  meta.maintainers = [ ];
 }
diff --git a/nixos/tests/novacomd.nix b/nixos/tests/novacomd.nix
index 2bbe30056055..25082b30b4e5 100644
--- a/nixos/tests/novacomd.nix
+++ b/nixos/tests/novacomd.nix
@@ -2,10 +2,7 @@ import ./make-test-python.nix (
   { pkgs, ... }:
   {
     name = "novacomd";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ dtzWill ];
-    };
-
+    meta.maintainers = [ ];
     nodes.machine =
       { ... }:
       {
diff --git a/pkgs/applications/misc/diff-pdf/default.nix b/pkgs/applications/misc/diff-pdf/default.nix
index 88d75a75fbe7..c4b9d33aed63 100644
--- a/pkgs/applications/misc/diff-pdf/default.nix
+++ b/pkgs/applications/misc/diff-pdf/default.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     description = "Simple tool for visually comparing two PDF files";
     license = lib.licenses.gpl2;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ dtzWill ];
+    maintainers = [ ];
     mainProgram = "diff-pdf";
   };
 }
diff --git a/pkgs/by-name/az/azpainter/package.nix b/pkgs/by-name/az/azpainter/package.nix
index 2ae82e143987..f5e740555e6c 100644
--- a/pkgs/by-name/az/azpainter/package.nix
+++ b/pkgs/by-name/az/azpainter/package.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
     description = "Full color painting software for illustration drawing";
     homepage = "http://azsky2.html.xdomain.jp/soft/azpainter.html";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ dtzWill ];
+    maintainers = [ ];
     platforms = with lib.platforms; linux ++ darwin;
     mainProgram = "azpainter";
   };
diff --git a/pkgs/by-name/ba/bashplotlib/package.nix b/pkgs/by-name/ba/bashplotlib/package.nix
index 891a04b773aa..f4e19fdcfe3e 100644
--- a/pkgs/by-name/ba/bashplotlib/package.nix
+++ b/pkgs/by-name/ba/bashplotlib/package.nix
@@ -29,7 +29,7 @@ python3Packages.buildPythonApplication {
   meta = {
     homepage = "https://github.com/glamp/bashplotlib";
     description = "Plotting in the terminal";
-    maintainers = with lib.maintainers; [ dtzWill ];
+    maintainers = [ ];
     license = lib.licenses.mit;
   };
 }
diff --git a/pkgs/by-name/bi/bibclean/package.nix b/pkgs/by-name/bi/bibclean/package.nix
index 710d0ed797be..7a32cdce0745 100644
--- a/pkgs/by-name/bi/bibclean/package.nix
+++ b/pkgs/by-name/bi/bibclean/package.nix
@@ -26,6 +26,6 @@ stdenv.mkDerivation rec {
     homepage = "http://ftp.math.utah.edu/pub/bibclean";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ dtzWill ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/bi/biblatex-check/package.nix b/pkgs/by-name/bi/biblatex-check/package.nix
index f7b7eee5d333..0cac66cc10c1 100644
--- a/pkgs/by-name/bi/biblatex-check/package.nix
+++ b/pkgs/by-name/bi/biblatex-check/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     description = "Python2/3 script for checking BibLatex .bib files";
     homepage = "https://github.com/Pezmc/BibLatex-Check";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dtzWill ];
+    maintainers = [ ];
     mainProgram = "biblatex-check";
   };
 }
diff --git a/pkgs/by-name/ch/chelf/package.nix b/pkgs/by-name/ch/chelf/package.nix
index addf2f4e49be..c331b418ad00 100644
--- a/pkgs/by-name/ch/chelf/package.nix
+++ b/pkgs/by-name/ch/chelf/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     description = "Change or display the stack size of an ELF binary";
     homepage = "https://github.com/Gottox/chelf";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ dtzWill ];
+    maintainers = [ ];
     mainProgram = "chelf";
   };
 }
diff --git a/pkgs/by-name/cr/crex/package.nix b/pkgs/by-name/cr/crex/package.nix
index bf982f754d9d..c08d5e9254c5 100644
--- a/pkgs/by-name/cr/crex/package.nix
+++ b/pkgs/by-name/cr/crex/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     description = "Explore, test, and check regular expressions in the terminal";
     homepage = "https://octobanana.com/software/crex";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dtzWill ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     mainProgram = "crex";
   };
diff --git a/pkgs/by-name/de/dedup/package.nix b/pkgs/by-name/de/dedup/package.nix
index bbdeb9431016..fa5106966c9e 100644
--- a/pkgs/by-name/de/dedup/package.nix
+++ b/pkgs/by-name/de/dedup/package.nix
@@ -46,6 +46,6 @@ stdenv.mkDerivation rec {
       bsd0
       isc
     ];
-    maintainers = with lib.maintainers; [ dtzWill ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/dy/dyncall/package.nix b/pkgs/by-name/dy/dyncall/package.nix
index 1a054088d248..dcede20c1d82 100644
--- a/pkgs/by-name/dy/dyncall/package.nix
+++ b/pkgs/by-name/dy/dyncall/package.nix
@@ -35,6 +35,6 @@ stdenv.mkDerivation rec {
     description = "Highly dynamic multi-platform foreign function call interface library";
     homepage = "https://www.dyncall.org";
     license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ dtzWill ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/el/ell/package.nix b/pkgs/by-name/el/ell/package.nix
index 72f4afab8b01..8f9679a0ee11 100644
--- a/pkgs/by-name/el/ell/package.nix
+++ b/pkgs/by-name/el/ell/package.nix
@@ -66,7 +66,6 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       mic92
-      dtzWill
     ];
   };
 }
diff --git a/pkgs/by-name/he/health-check/package.nix b/pkgs/by-name/he/health-check/package.nix
index 4916f95d241a..098e979e50cc 100644
--- a/pkgs/by-name/he/health-check/package.nix
+++ b/pkgs/by-name/he/health-check/package.nix
@@ -39,6 +39,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/ColinIanKing/health-check";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ dtzWill ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/iw/iwd/package.nix b/pkgs/by-name/iw/iwd/package.nix
index d0381262d2b3..0fab76af19c4 100644
--- a/pkgs/by-name/iw/iwd/package.nix
+++ b/pkgs/by-name/iw/iwd/package.nix
@@ -132,7 +132,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      dtzWill
       fpletz
     ];
   };
diff --git a/pkgs/by-name/lc/lcdf-typetools/package.nix b/pkgs/by-name/lc/lcdf-typetools/package.nix
index afe4dcbb58ee..bddf45a1a78b 100644
--- a/pkgs/by-name/lc/lcdf-typetools/package.nix
+++ b/pkgs/by-name/lc/lcdf-typetools/package.nix
@@ -24,6 +24,6 @@ stdenv.mkDerivation rec {
     description = "Utilities for manipulating OpenType, PostScript Type 1, and Multiple Master fonts";
     homepage = "https://www.lcdf.org/type";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ dtzWill ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ld/ldns/package.nix b/pkgs/by-name/ld/ldns/package.nix
index a076082fb91f..36bc1f114782 100644
--- a/pkgs/by-name/ld/ldns/package.nix
+++ b/pkgs/by-name/ld/ldns/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
     description = "Library with the aim of simplifying DNS programming in C";
     homepage = "https://www.nlnetlabs.nl/projects/ldns/";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ dtzWill ];
+    maintainers = [ ];
     mainProgram = "drill";
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/le/less/package.nix b/pkgs/by-name/le/less/package.nix
index b432523f41b1..7a726d57f1b3 100644
--- a/pkgs/by-name/le/less/package.nix
+++ b/pkgs/by-name/le/less/package.nix
@@ -53,8 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     mainProgram = "less";
     maintainers = with lib.maintainers; [
-      # dtzWill is not active
-      dtzWill
       mdaniels5757
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/li/light/package.nix b/pkgs/by-name/li/light/package.nix
index 6b1052e6fe6d..25d82ddb9425 100644
--- a/pkgs/by-name/li/light/package.nix
+++ b/pkgs/by-name/li/light/package.nix
@@ -45,7 +45,6 @@ stdenv.mkDerivation {
     mainProgram = "light";
     maintainers = with lib.maintainers; [
       puffnfresh
-      dtzWill
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
index bef015a0756b..55afde78f596 100644
--- a/pkgs/by-name/mu/musl/package.nix
+++ b/pkgs/by-name/mu/musl/package.nix
@@ -207,7 +207,6 @@ stdenv.mkDerivation rec {
     ];
     maintainers = with lib.maintainers; [
       thoughtpolice
-      dtzWill
     ];
   };
 }
diff --git a/pkgs/by-name/nu/numatop/package.nix b/pkgs/by-name/nu/numatop/package.nix
index 5f5a867baed4..138b49c73e43 100644
--- a/pkgs/by-name/nu/numatop/package.nix
+++ b/pkgs/by-name/nu/numatop/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "numatop";
     homepage = "https://01.org/numatop";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ dtzWill ];
+    maintainers = [ ];
     platforms = [
       "i686-linux"
       "x86_64-linux"
diff --git a/pkgs/by-name/po/power-calibrate/package.nix b/pkgs/by-name/po/power-calibrate/package.nix
index a1c7a8f6a10b..cb7487fac94e 100644
--- a/pkgs/by-name/po/power-calibrate/package.nix
+++ b/pkgs/by-name/po/power-calibrate/package.nix
@@ -27,6 +27,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/ColinIanKing/power-calibrate";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ dtzWill ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/rw/rw/package.nix b/pkgs/by-name/rw/rw/package.nix
index d4fc0abff623..ec36ff41beaf 100644
--- a/pkgs/by-name/rw/rw/package.nix
+++ b/pkgs/by-name/rw/rw/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
       dd with standard style command line flags.
     '';
     license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ dtzWill ];
+    maintainers = [ ];
     mainProgram = "rw";
   };
 }
diff --git a/pkgs/by-name/sa/samurai/package.nix b/pkgs/by-name/sa/samurai/package.nix
index 37a879be2e56..02a5b537bf57 100644
--- a/pkgs/by-name/sa/samurai/package.nix
+++ b/pkgs/by-name/sa/samurai/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
       mit
       asl20
     ]; # see LICENSE
-    maintainers = with lib.maintainers; [ dtzWill ];
+    maintainers = [ ];
     mainProgram = "samu";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/tx/txr/package.nix b/pkgs/by-name/tx/txr/package.nix
index 6e3d2cd71410..8951b5160e78 100644
--- a/pkgs/by-name/tx/txr/package.nix
+++ b/pkgs/by-name/tx/txr/package.nix
@@ -70,9 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     changelog = "https://www.kylheku.com/cgit/txr/tree/RELNOTES?h=txr-${finalAttrs.version}";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [
-      dtzWill
-    ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/vi/vivid/package.nix b/pkgs/by-name/vi/vivid/package.nix
index ea7fe8db1a41..a6d357aa81e0 100644
--- a/pkgs/by-name/vi/vivid/package.nix
+++ b/pkgs/by-name/vi/vivid/package.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage rec {
       asl20 # or
       mit
     ];
-    maintainers = [ lib.maintainers.dtzWill ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     mainProgram = "vivid";
   };
diff --git a/pkgs/by-name/xb/xbps/package.nix b/pkgs/by-name/xb/xbps/package.nix
index cf79497e1e4d..5b66db055e56 100644
--- a/pkgs/by-name/xb/xbps/package.nix
+++ b/pkgs/by-name/xb/xbps/package.nix
@@ -50,6 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "X Binary Package System";
     platforms = lib.platforms.linux; # known to not work on Darwin, at least
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ dtzWill ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/xl/xlayoutdisplay/package.nix b/pkgs/by-name/xl/xlayoutdisplay/package.nix
index f05f6834833f..5c1efac749b5 100644
--- a/pkgs/by-name/xl/xlayoutdisplay/package.nix
+++ b/pkgs/by-name/xl/xlayoutdisplay/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Detects and arranges linux display outputs, using XRandR for detection and xrandr for arrangement";
     homepage = "https://github.com/alex-courtis/xlayoutdisplay";
-    maintainers = with lib.maintainers; [ dtzWill ];
+    maintainers = [ ];
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
     mainProgram = "xlayoutdisplay";
diff --git a/pkgs/by-name/xt/xtruss/package.nix b/pkgs/by-name/xt/xtruss/package.nix
index 2545b275bf13..2a4c259431ca 100644
--- a/pkgs/by-name/xt/xtruss/package.nix
+++ b/pkgs/by-name/xt/xtruss/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     description = "Easy-to-use X protocol tracing program";
     homepage = "https://www.chiark.greenend.org.uk/~sgtatham/xtruss";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dtzWill ];
+    maintainers = [ ];
     mainProgram = "xtruss";
   };
 }
diff --git a/pkgs/development/libraries/readline/8.3.nix b/pkgs/development/libraries/readline/8.3.nix
index c25c2007da03..bc28262304fd 100644
--- a/pkgs/development/libraries/readline/8.3.nix
+++ b/pkgs/development/libraries/readline/8.3.nix
@@ -114,7 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     license = lib.licenses.gpl3Plus;
 
-    maintainers = with lib.maintainers; [ dtzWill ];
+    maintainers = [ ];
 
     platforms = lib.platforms.unix ++ lib.platforms.windows;
     branch = "8.3";
diff --git a/pkgs/development/libraries/sqlite/sqlar.nix b/pkgs/development/libraries/sqlite/sqlar.nix
index 62274cc03916..2658a2b5d7f1 100644
--- a/pkgs/development/libraries/sqlite/sqlar.nix
+++ b/pkgs/development/libraries/sqlite/sqlar.nix
@@ -41,6 +41,6 @@ stdenv.mkDerivation {
     description = "SQLite Archive utilities";
     license = lib.licenses.bsd2;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ dtzWill ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/tools/analysis/rizin/cutter.nix b/pkgs/development/tools/analysis/rizin/cutter.nix
index a1656b09588d..d44b307c51e0 100644
--- a/pkgs/development/tools/analysis/rizin/cutter.nix
+++ b/pkgs/development/tools/analysis/rizin/cutter.nix
@@ -93,10 +93,7 @@ let
       homepage = src.meta.homepage;
       license = lib.licenses.gpl3;
       mainProgram = "cutter";
-      maintainers = with lib.maintainers; [
-        mic92
-        dtzWill
-      ];
+      maintainers = with lib.maintainers; [ mic92 ];
       inherit (rizin.meta) platforms;
     };
   };
diff --git a/pkgs/development/tools/minizinc/ide.nix b/pkgs/development/tools/minizinc/ide.nix
index b70ca26a24dc..6cefa8237e8d 100644
--- a/pkgs/development/tools/minizinc/ide.nix
+++ b/pkgs/development/tools/minizinc/ide.nix
@@ -92,6 +92,6 @@ stdenv.mkDerivation rec {
     '';
     license = lib.licenses.mpl20;
     platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.dtzWill ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/os-specific/linux/fwts/module.nix b/pkgs/os-specific/linux/fwts/module.nix
index 0483fa2658d0..884edbd97d6c 100644
--- a/pkgs/os-specific/linux/fwts/module.nix
+++ b/pkgs/os-specific/linux/fwts/module.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     inherit (fwts.meta) homepage license;
     description = fwts.meta.description + "(efi-runtime kernel module)";
-    maintainers = with lib.maintainers; [ dtzWill ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/tools/misc/birdfont/default.nix b/pkgs/tools/misc/birdfont/default.nix
index 4cc6f208a41a..e9e5f6efb85d 100644
--- a/pkgs/tools/misc/birdfont/default.nix
+++ b/pkgs/tools/misc/birdfont/default.nix
@@ -70,6 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Font editor which can generate fonts in TTF, EOT, SVG and BIRDFONT format";
     homepage = "https://birdfont.org";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ dtzWill ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/tools/misc/birdfont/xmlbird.nix b/pkgs/tools/misc/birdfont/xmlbird.nix
index a7ac65105866..83a219bc6487 100644
--- a/pkgs/tools/misc/birdfont/xmlbird.nix
+++ b/pkgs/tools/misc/birdfont/xmlbird.nix
@@ -41,6 +41,6 @@ stdenv.mkDerivation rec {
     description = "XML parser for Vala and C programs";
     homepage = "https://birdfont.org/xmlbird.php";
     license = lib.licenses.lgpl3;
-    maintainers = with lib.maintainers; [ dtzWill ];
+    maintainers = [ ];
   };
 }
