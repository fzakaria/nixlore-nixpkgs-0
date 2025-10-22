From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop ttuegel
Date: Wed, 22 Oct 2025 16:54:54 +0000
Message-ID: <454605.patch.ca2a68396856@nixpkgs.nixlore.dev>
In-Reply-To: <454605@nixpkgs.nixlore.dev>
References: <454605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454605/commits/ca2a683968568d2c139e3e1a57793ad67bf8dbbf
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS                                              | 10 +++++-----
 maintainers/maintainer-list.nix                        |  6 ------
 maintainers/team-list.nix                              |  1 -
 nixos/tests/sddm.nix                                   |  4 ++--
 pkgs/applications/audio/clementine/default.nix         |  2 +-
 pkgs/applications/display-managers/sddm/unwrapped.nix  |  1 -
 pkgs/applications/networking/dropbox/default.nix       |  2 +-
 pkgs/applications/networking/irc/quassel/default.nix   |  2 +-
 pkgs/by-name/ar/arpack/package.nix                     |  1 -
 pkgs/by-name/at/ats2/package.nix                       |  1 -
 pkgs/by-name/au/audacious-bare/package.nix             |  1 -
 pkgs/by-name/bi/biber/package.nix                      |  2 +-
 pkgs/by-name/cm/cmake/package.nix                      |  1 -
 pkgs/by-name/es/es/package.nix                         |  1 -
 pkgs/by-name/fr/freetype/package.nix                   |  2 +-
 pkgs/by-name/hp/hplip/package.nix                      |  2 +-
 pkgs/by-name/io/iosevka/package.nix                    |  1 -
 pkgs/by-name/ip/ipe/package.nix                        |  2 +-
 pkgs/by-name/js/jsoncpp/package.nix                    |  2 +-
 pkgs/by-name/li/libfm/package.nix                      |  2 +-
 pkgs/by-name/li/libxkbcommon_8/package.nix             |  4 +---
 pkgs/by-name/me/media-player-info/package.nix          |  2 +-
 pkgs/by-name/me/menu-cache/package.nix                 |  2 +-
 pkgs/by-name/op/openlibm/package.nix                   |  2 +-
 pkgs/by-name/op/openslp/package.nix                    |  2 +-
 pkgs/by-name/op/openspecfun/package.nix                |  2 +-
 pkgs/by-name/ot/otfcc/package.nix                      |  2 +-
 pkgs/by-name/pc/pcmanfm/package.nix                    |  2 +-
 pkgs/by-name/po/postiats-utilities/package.nix         |  2 +-
 pkgs/by-name/ru/rubber/package.nix                     |  1 -
 pkgs/by-name/so/source-sans-pro/package.nix            |  2 +-
 pkgs/by-name/so/source-sans/package.nix                |  2 +-
 pkgs/by-name/so/source-serif-pro/package.nix           |  2 +-
 pkgs/by-name/so/source-serif/package.nix               |  2 +-
 pkgs/by-name/ta/taglib/package.nix                     |  2 +-
 pkgs/by-name/ta/taglib_1/package.nix                   |  2 +-
 pkgs/by-name/ua/ua/package.nix                         |  2 +-
 pkgs/by-name/vc/vcsh/package.nix                       |  1 -
 pkgs/by-name/vo/vobsub2srt/package.nix                 |  2 +-
 pkgs/by-name/z3/z3/package.nix                         |  1 -
 pkgs/data/fonts/lohit-fonts/default.nix                |  1 -
 pkgs/development/haskell-modules/hoogle.nix            |  2 +-
 pkgs/development/libraries/grantlee/5/default.nix      |  2 +-
 pkgs/development/libraries/gstreamer/core/default.nix  |  1 -
 pkgs/development/libraries/kde-frameworks/default.nix  |  1 -
 pkgs/development/libraries/kdiagram/default.nix        |  2 +-
 pkgs/development/libraries/kdsoap/default.nix          |  2 +-
 pkgs/development/libraries/pcre2/default.nix           |  2 +-
 .../libraries/phonon/backends/gstreamer.nix            |  2 +-
 pkgs/development/libraries/phonon/default.nix          |  2 +-
 .../libraries/plasma-wayland-protocols/default.nix     |  2 +-
 pkgs/development/libraries/polkit-qt-1/default.nix     |  2 +-
 pkgs/development/libraries/poppler/default.nix         |  2 +-
 pkgs/development/libraries/qca/default.nix             |  2 +-
 pkgs/development/libraries/qt-5/modules/qtbase.nix     |  1 -
 pkgs/development/libraries/qt-5/qtModule.nix           |  1 -
 .../libraries/science/math/openblas/default.nix        |  2 +-
 .../libraries/science/math/suitesparse/default.nix     |  2 +-
 pkgs/tools/inputmethods/ibus/default.nix               |  2 +-
 59 files changed, 47 insertions(+), 71 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index c21cb14fe11e..63b86f297ea1 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -265,15 +265,15 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /lib/licenses.nix @alyssais @emilazy @jopejoe1
 
 # Qt
-/pkgs/development/libraries/qt-5 @K900 @NickCao @SuperSandro2000 @ttuegel
-/pkgs/development/libraries/qt-6 @K900 @NickCao @SuperSandro2000 @ttuegel
+/pkgs/development/libraries/qt-5 @K900 @NickCao @SuperSandro2000
+/pkgs/development/libraries/qt-6 @K900 @NickCao @SuperSandro2000
 
 # KDE Frameworks 5
-/pkgs/development/libraries/kde-frameworks @K900 @NickCao @SuperSandro2000 @ttuegel
+/pkgs/development/libraries/kde-frameworks @K900 @NickCao @SuperSandro2000
 
 # KDE / Plasma 6
-/pkgs/kde @K900 @NickCao @SuperSandro2000 @ttuegel
-/maintainers/scripts/kde @K900 @NickCao @SuperSandro2000 @ttuegel
+/pkgs/kde @K900 @NickCao @SuperSandro2000
+/maintainers/scripts/kde @K900 @NickCao @SuperSandro2000
 
 # PostgreSQL and related stuff
 /pkgs/by-name/po/postgresqlTestHook @NixOS/postgres
diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 12819314ff2a..bc1ce209d93c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -26660,12 +26660,6 @@
     githubId = 77488956;
     name = "Timothy Tschnitzel";
   };
-  ttuegel = {
-    email = "ttuegel@mailbox.org";
-    github = "ttuegel";
-    githubId = 563054;
-    name = "Thomas Tuegel";
-  };
   tu-maurice = {
     email = "valentin.gehrke+nixpkgs@zom.bi";
     github = "tu-maurice";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 89fcb5dc007e..6935237e2fa9 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -1104,7 +1104,6 @@ with lib.maintainers;
       mjm
       nickcao
       SuperSandro2000
-      ttuegel
     ];
     github = "qt-kde";
     scope = "Maintain the Qt framework, KDE application suite, Plasma desktop environment and related projects.";
diff --git a/nixos/tests/sddm.nix b/nixos/tests/sddm.nix
index 4a3b1321b7d6..ad51e63570e9 100644
--- a/nixos/tests/sddm.nix
+++ b/nixos/tests/sddm.nix
@@ -34,8 +34,8 @@
     { lib, ... }:
     {
       name = "sddm-autologin";
-      meta = with lib.maintainers; {
-        maintainers = [ ttuegel ];
+      meta = {
+        maintainers = [ ];
       };
 
       nodes.machine = {
diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
index f259950ecb67..3d4aed4d2015 100644
--- a/pkgs/applications/audio/clementine/default.nix
+++ b/pkgs/applications/audio/clementine/default.nix
@@ -152,6 +152,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     mainProgram = "clementine";
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/applications/display-managers/sddm/unwrapped.nix b/pkgs/applications/display-managers/sddm/unwrapped.nix
index e3b2389f2f10..b900116969e8 100644
--- a/pkgs/applications/display-managers/sddm/unwrapped.nix
+++ b/pkgs/applications/display-managers/sddm/unwrapped.nix
@@ -112,7 +112,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "QML based X11 display manager";
     homepage = "https://github.com/sddm/sddm";
     maintainers = with maintainers; [
-      ttuegel
       k900
     ];
     platforms = platforms.linux;
diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index e2e03f4b8b63..cb5e338d8df4 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -131,7 +131,7 @@ buildFHSEnv {
     description = "Online stored folders (daemon version)";
     homepage = "https://www.dropbox.com/";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
     platforms = [
       "i686-linux"
       "x86_64-linux"
diff --git a/pkgs/applications/networking/irc/quassel/default.nix b/pkgs/applications/networking/irc/quassel/default.nix
index 9fffbd27288c..3928afdc2c4f 100644
--- a/pkgs/applications/networking/irc/quassel/default.nix
+++ b/pkgs/applications/networking/irc/quassel/default.nix
@@ -121,7 +121,7 @@ in
       as WeeChat, but graphical (based on Qt4/KDE4 or Qt5/KF5).
     '';
     license = licenses.gpl3;
-    maintainers = with maintainers; [ ttuegel ];
+    maintainers = [ ];
     mainProgram =
       if monolithic then
         "quassel"
diff --git a/pkgs/by-name/ar/arpack/package.nix b/pkgs/by-name/ar/arpack/package.nix
index 494e0c0db673..74ac1f449b58 100644
--- a/pkgs/by-name/ar/arpack/package.nix
+++ b/pkgs/by-name/ar/arpack/package.nix
@@ -93,7 +93,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Collection of Fortran77 subroutines to solve large scale eigenvalue problems";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
-      ttuegel
       dotlambda
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/at/ats2/package.nix b/pkgs/by-name/at/ats2/package.nix
index 172ba12c1342..3515ca882c1a 100644
--- a/pkgs/by-name/at/ats2/package.nix
+++ b/pkgs/by-name/at/ats2/package.nix
@@ -77,7 +77,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     maintainers = with maintainers; [
       thoughtpolice
-      ttuegel
       bbarker
     ];
   };
diff --git a/pkgs/by-name/au/audacious-bare/package.nix b/pkgs/by-name/au/audacious-bare/package.nix
index 1facef24df22..26db7531e2fe 100644
--- a/pkgs/by-name/au/audacious-bare/package.nix
+++ b/pkgs/by-name/au/audacious-bare/package.nix
@@ -51,7 +51,6 @@ stdenv.mkDerivation rec {
     mainProgram = "audacious";
     maintainers = with lib.maintainers; [
       ramkromberg
-      ttuegel
       thiagokokada
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/bi/biber/package.nix b/pkgs/by-name/bi/biber/package.nix
index 0d6dbed84676..6cf6bd5dd3fa 100644
--- a/pkgs/by-name/bi/biber/package.nix
+++ b/pkgs/by-name/bi/biber/package.nix
@@ -69,7 +69,7 @@ perlPackages.buildPerlModule {
     description = "Backend for BibLaTeX";
     license = biberSource.meta.license;
     platforms = platforms.unix;
-    maintainers = [ maintainers.ttuegel ];
+    maintainers = [ ];
     mainProgram = "biber";
   };
 }
diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 3f099d56c7f9..8bf235d84783 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -206,7 +206,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://cmake.org/cmake/help/v${lib.versions.majorMinor finalAttrs.version}/release/${lib.versions.majorMinor finalAttrs.version}.html";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
-      ttuegel
       lnl7
     ];
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/es/es/package.nix b/pkgs/by-name/es/es/package.nix
index 78bfa8981cf5..013955475834 100644
--- a/pkgs/by-name/es/es/package.nix
+++ b/pkgs/by-name/es/es/package.nix
@@ -52,7 +52,6 @@ stdenv.mkDerivation rec {
     license = licenses.publicDomain;
     maintainers = with maintainers; [
       sjmackenzie
-      ttuegel
     ];
     platforms = platforms.all;
   };
diff --git a/pkgs/by-name/fr/freetype/package.nix b/pkgs/by-name/fr/freetype/package.nix
index 2ffbca5c44f6..6a2ad3920bef 100644
--- a/pkgs/by-name/fr/freetype/package.nix
+++ b/pkgs/by-name/fr/freetype/package.nix
@@ -142,6 +142,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.gpl2Plus; # or the FreeType License (BSD + advertising clause)
     platforms = platforms.all;
     pkgConfigModules = [ "freetype2" ];
-    maintainers = with maintainers; [ ttuegel ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
index fa9cd6bf492d..7a4a50a0e954 100644
--- a/pkgs/by-name/hp/hplip/package.nix
+++ b/pkgs/by-name/hp/hplip/package.nix
@@ -356,6 +356,6 @@ python3Packages.buildPythonApplication {
           gpl2Plus
         ];
     platforms = lib.attrNames hplipPlatforms;
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/io/iosevka/package.nix b/pkgs/by-name/io/iosevka/package.nix
index c6fc14bfd5ee..f5eb7b822f7c 100644
--- a/pkgs/by-name/io/iosevka/package.nix
+++ b/pkgs/by-name/io/iosevka/package.nix
@@ -147,7 +147,6 @@ buildNpmPackage rec {
     license = licenses.ofl;
     platforms = platforms.all;
     maintainers = with maintainers; [
-      ttuegel
       lunik1
     ];
   };
diff --git a/pkgs/by-name/ip/ipe/package.nix b/pkgs/by-name/ip/ipe/package.nix
index e72d1455778e..48e6dfc8decc 100644
--- a/pkgs/by-name/ip/ipe/package.nix
+++ b/pkgs/by-name/ip/ipe/package.nix
@@ -112,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
       It supports making small figures for inclusion into LaTeX-documents
       as well as presentations in PDF.
     '';
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/js/jsoncpp/package.nix b/pkgs/by-name/js/jsoncpp/package.nix
index 729dd5408735..c8ad016c559f 100644
--- a/pkgs/by-name/js/jsoncpp/package.nix
+++ b/pkgs/by-name/js/jsoncpp/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://github.com/open-source-parsers/jsoncpp";
     description = "C++ library for interacting with JSON";
-    maintainers = with maintainers; [ ttuegel ];
+    maintainers = [ ];
     license = licenses.mit;
     platforms = platforms.all;
   };
diff --git a/pkgs/by-name/li/libfm/package.nix b/pkgs/by-name/li/libfm/package.nix
index 6b2eacdc2b2c..8dd517ff93ee 100644
--- a/pkgs/by-name/li/libfm/package.nix
+++ b/pkgs/by-name/li/libfm/package.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://blog.lxde.org/category/pcmanfm/";
     license = lib.licenses.lgpl21Plus;
     description = "Glib-based library for file management";
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/li/libxkbcommon_8/package.nix b/pkgs/by-name/li/libxkbcommon_8/package.nix
index 5c0e5bd400d5..7b2c2450d3c3 100644
--- a/pkgs/by-name/li/libxkbcommon_8/package.nix
+++ b/pkgs/by-name/li/libxkbcommon_8/package.nix
@@ -96,9 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://xkbcommon.org";
     changelog = "https://github.com/xkbcommon/libxkbcommon/blob/xkbcommon-${finalAttrs.version}/NEWS.md";
     license = licenses.mit;
-    maintainers = with maintainers; [
-      ttuegel
-    ];
+    maintainers = [ ];
     mainProgram = "xkbcli";
     platforms = with platforms; unix;
     pkgConfigModules = [
diff --git a/pkgs/by-name/me/media-player-info/package.nix b/pkgs/by-name/me/media-player-info/package.nix
index 2106ddcc598d..aa364ec77a94 100644
--- a/pkgs/by-name/me/media-player-info/package.nix
+++ b/pkgs/by-name/me/media-player-info/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     description = "Repository of data files describing media player capabilities";
     homepage = "https://www.freedesktop.org/wiki/Software/media-player-info/";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ ttuegel ];
+    maintainers = [ ];
     platforms = with platforms; linux;
   };
 }
diff --git a/pkgs/by-name/me/menu-cache/package.nix b/pkgs/by-name/me/menu-cache/package.nix
index 34e522e6f797..b4b3b8b611a0 100644
--- a/pkgs/by-name/me/menu-cache/package.nix
+++ b/pkgs/by-name/me/menu-cache/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library to read freedesktop.org menu files";
     homepage = "https://blog.lxde.org/tag/menu-cache/";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.ttuegel ];
+    maintainers = [ ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/op/openlibm/package.nix b/pkgs/by-name/op/openlibm/package.nix
index 09f459ca5fcf..7645362fa958 100644
--- a/pkgs/by-name/op/openlibm/package.nix
+++ b/pkgs/by-name/op/openlibm/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     description = "High quality system independent, portable, open source libm implementation";
     homepage = "https://openlibm.org/";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.ttuegel ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/op/openslp/package.nix b/pkgs/by-name/op/openslp/package.nix
index 503daabb90bd..80578d95437f 100644
--- a/pkgs/by-name/op/openslp/package.nix
+++ b/pkgs/by-name/op/openslp/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "http://www.openslp.org/";
     description = "Open-source implementation of the IETF Service Location Protocol";
-    maintainers = with maintainers; [ ttuegel ];
+    maintainers = [ ];
     license = licenses.bsd3;
     platforms = platforms.all;
     # never built on aarch64-darwin since first introduction in nixpkgs
diff --git a/pkgs/by-name/op/openspecfun/package.nix b/pkgs/by-name/op/openspecfun/package.nix
index 122fe6cd2e4a..d3c7715b13dd 100644
--- a/pkgs/by-name/op/openspecfun/package.nix
+++ b/pkgs/by-name/op/openspecfun/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     description = "Collection of special mathematical functions";
     homepage = "https://github.com/JuliaLang/openspecfun";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.ttuegel ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/ot/otfcc/package.nix b/pkgs/by-name/ot/otfcc/package.nix
index a5a8478867b8..854716dac736 100644
--- a/pkgs/by-name/ot/otfcc/package.nix
+++ b/pkgs/by-name/ot/otfcc/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/caryll/otfcc";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ ttuegel ];
+    maintainers = [ ];
     # Build fails on all platforms with
     #        > configure flags: gmake
     #   > ** Warning: action 'xcode4' sets 'os' field, which is deprecated, use 'targetos' instead.
diff --git a/pkgs/by-name/pc/pcmanfm/package.nix b/pkgs/by-name/pc/pcmanfm/package.nix
index 236c76334299..39b35ee63087 100644
--- a/pkgs/by-name/pc/pcmanfm/package.nix
+++ b/pkgs/by-name/pc/pcmanfm/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://blog.lxde.org/category/pcmanfm/";
     license = lib.licenses.gpl2Plus;
     description = "File manager with GTK interface";
-    maintainers = [ lib.maintainers.ttuegel ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "pcmanfm";
   };
diff --git a/pkgs/by-name/po/postiats-utilities/package.nix b/pkgs/by-name/po/postiats-utilities/package.nix
index 8e00897e79cd..41b9cb875b96 100644
--- a/pkgs/by-name/po/postiats-utilities/package.nix
+++ b/pkgs/by-name/po/postiats-utilities/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/Hibou57/PostiATS-Utilities";
     license = licenses.bsd2;
     platforms = platforms.linux;
-    maintainers = [ maintainers.ttuegel ];
+    maintainers = [ ];
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/ru/rubber/package.nix b/pkgs/by-name/ru/rubber/package.nix
index e2febe3d0b93..46b5e1f2013d 100644
--- a/pkgs/by-name/ru/rubber/package.nix
+++ b/pkgs/by-name/ru/rubber/package.nix
@@ -58,7 +58,6 @@ pypkgs.buildPythonApplication rec {
     license = licenses.gpl2Plus;
     homepage = "https://gitlab.com/latex-rubber/rubber";
     maintainers = with maintainers; [
-      ttuegel
       peterhoeg
     ];
     platforms = platforms.unix;
diff --git a/pkgs/by-name/so/source-sans-pro/package.nix b/pkgs/by-name/so/source-sans-pro/package.nix
index b31466ba924b..72552441674f 100644
--- a/pkgs/by-name/so/source-sans-pro/package.nix
+++ b/pkgs/by-name/so/source-sans-pro/package.nix
@@ -33,6 +33,6 @@ stdenvNoCC.mkDerivation rec {
     description = "Sans serif font family for user interface environments (version of Source Sans before being renamed)";
     license = licenses.ofl;
     platforms = platforms.all;
-    maintainers = with maintainers; [ ttuegel ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/so/source-sans/package.nix b/pkgs/by-name/so/source-sans/package.nix
index 64c28e7a4e05..5b3f5d05096f 100644
--- a/pkgs/by-name/so/source-sans/package.nix
+++ b/pkgs/by-name/so/source-sans/package.nix
@@ -28,6 +28,6 @@ stdenvNoCC.mkDerivation rec {
     description = "Sans serif font family for user interface environments";
     license = licenses.ofl;
     platforms = platforms.all;
-    maintainers = with maintainers; [ ttuegel ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/so/source-serif-pro/package.nix b/pkgs/by-name/so/source-serif-pro/package.nix
index 1a12a8d2fcd4..f011282ddfa9 100644
--- a/pkgs/by-name/so/source-serif-pro/package.nix
+++ b/pkgs/by-name/so/source-serif-pro/package.nix
@@ -33,6 +33,6 @@ stdenvNoCC.mkDerivation rec {
     description = "Typeface for setting text in many sizes, weights, and languages. Designed to complement Source Sans";
     license = licenses.ofl;
     platforms = platforms.all;
-    maintainers = with maintainers; [ ttuegel ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/so/source-serif/package.nix b/pkgs/by-name/so/source-serif/package.nix
index fbbe7f40865d..59b59cabf023 100644
--- a/pkgs/by-name/so/source-serif/package.nix
+++ b/pkgs/by-name/so/source-serif/package.nix
@@ -28,6 +28,6 @@ stdenvNoCC.mkDerivation rec {
     description = "Typeface for setting text in many sizes, weights, and languages. Designed to complement Source Sans";
     license = licenses.ofl;
     platforms = platforms.all;
-    maintainers = with maintainers; [ ttuegel ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ta/taglib/package.nix b/pkgs/by-name/ta/taglib/package.nix
index 8b23abdf2c27..3c51d2d1a098 100644
--- a/pkgs/by-name/ta/taglib/package.nix
+++ b/pkgs/by-name/ta/taglib/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl21Only
       mpl11
     ];
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
     pkgConfigModules = [
       "taglib"
       "taglib_c"
diff --git a/pkgs/by-name/ta/taglib_1/package.nix b/pkgs/by-name/ta/taglib_1/package.nix
index 219cb617f7c7..72ced5301a8b 100644
--- a/pkgs/by-name/ta/taglib_1/package.nix
+++ b/pkgs/by-name/ta/taglib_1/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl21Only
       mpl11
     ];
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
     pkgConfigModules = [
       "taglib"
       "taglib_c"
diff --git a/pkgs/by-name/ua/ua/package.nix b/pkgs/by-name/ua/ua/package.nix
index eccaf2b27747..d9a78f23a3a7 100644
--- a/pkgs/by-name/ua/ua/package.nix
+++ b/pkgs/by-name/ua/ua/package.nix
@@ -35,6 +35,6 @@ buildGoModule {
     homepage = "https://github.com/sloonz/ua";
     license = licenses.isc;
     description = "Universal Aggregator";
-    maintainers = with maintainers; [ ttuegel ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/vc/vcsh/package.nix b/pkgs/by-name/vc/vcsh/package.nix
index 50d657e0235e..925bee52fc64 100644
--- a/pkgs/by-name/vc/vcsh/package.nix
+++ b/pkgs/by-name/vc/vcsh/package.nix
@@ -50,7 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/RichiH/vcsh/blob/v${finalAttrs.version}/changelog";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
-      ttuegel
       alerque
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/vo/vobsub2srt/package.nix b/pkgs/by-name/vo/vobsub2srt/package.nix
index 71ec2ceb2d68..83d2faa67381 100644
--- a/pkgs/by-name/vo/vobsub2srt/package.nix
+++ b/pkgs/by-name/vo/vobsub2srt/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
     description = "Converts VobSub subtitles into SRT subtitles";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.ttuegel ];
+    maintainers = [ ];
     mainProgram = "vobsub2srt";
   };
 }
diff --git a/pkgs/by-name/z3/z3/package.nix b/pkgs/by-name/z3/z3/package.nix
index 4d56cbb93755..dd4e3c70c1c3 100644
--- a/pkgs/by-name/z3/z3/package.nix
+++ b/pkgs/by-name/z3/z3/package.nix
@@ -177,7 +177,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       thoughtpolice
-      ttuegel
       numinit
     ];
     pkgConfigModules = lib.optionals useCmakeBuild [ "z3" ];
diff --git a/pkgs/data/fonts/lohit-fonts/default.nix b/pkgs/data/fonts/lohit-fonts/default.nix
index 58c83ec56640..8a00810589c7 100644
--- a/pkgs/data/fonts/lohit-fonts/default.nix
+++ b/pkgs/data/fonts/lohit-fonts/default.nix
@@ -131,7 +131,6 @@ let
         homepage = "https://pagure.io/lohit";
         maintainers = [
           lib.maintainers.mathnerd314
-          lib.maintainers.ttuegel
         ];
         # Set a non-zero priority to allow easy overriding of the
         # fontconfig configuration files.
diff --git a/pkgs/development/haskell-modules/hoogle.nix b/pkgs/development/haskell-modules/hoogle.nix
index 7d2e3517f979..9b14a142f441 100644
--- a/pkgs/development/haskell-modules/hoogle.nix
+++ b/pkgs/development/haskell-modules/hoogle.nix
@@ -144,6 +144,6 @@ buildPackages.stdenv.mkDerivation (finalAttrs: {
     description = "Local Hoogle database";
     platforms = ghc.meta.platforms;
     hydraPlatforms = with lib.platforms; none;
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/libraries/grantlee/5/default.nix b/pkgs/development/libraries/grantlee/5/default.nix
index f5db48e14988..4f9aba6f8e1e 100644
--- a/pkgs/development/libraries/grantlee/5/default.nix
+++ b/pkgs/development/libraries/grantlee/5/default.nix
@@ -61,7 +61,7 @@ mkDerivation rec {
       and the design of Django is reused in Grantlee.'';
 
     homepage = "https://github.com/steveire/grantlee";
-    maintainers = [ maintainers.ttuegel ];
+    maintainers = [ ];
     license = licenses.lgpl21;
     inherit (qtbase.meta) platforms;
   };
diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
index 74237baa194f..4be3437f12b7 100644
--- a/pkgs/development/libraries/gstreamer/core/default.nix
+++ b/pkgs/development/libraries/gstreamer/core/default.nix
@@ -155,7 +155,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = platforms.unix;
     maintainers = with maintainers; [
-      ttuegel
       matthewbauer
     ];
   };
diff --git a/pkgs/development/libraries/kde-frameworks/default.nix b/pkgs/development/libraries/kde-frameworks/default.nix
index ea46176de9fe..c030b291096b 100644
--- a/pkgs/development/libraries/kde-frameworks/default.nix
+++ b/pkgs/development/libraries/kde-frameworks/default.nix
@@ -31,7 +31,6 @@
 
 let
   maintainers = with lib.maintainers; [
-    ttuegel
     nyanloutre
   ];
   license = with lib.licenses; [
diff --git a/pkgs/development/libraries/kdiagram/default.nix b/pkgs/development/libraries/kdiagram/default.nix
index 6d52a84c97b8..0146e23ae88f 100644
--- a/pkgs/development/libraries/kdiagram/default.nix
+++ b/pkgs/development/libraries/kdiagram/default.nix
@@ -30,6 +30,6 @@ mkDerivation rec {
     description = "Libraries for creating business diagrams";
     license = lib.licenses.gpl2;
     platforms = qtbase.meta.platforms;
-    maintainers = [ lib.maintainers.ttuegel ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/libraries/kdsoap/default.nix b/pkgs/development/libraries/kdsoap/default.nix
index 971448f1b226..8210a09a444d 100644
--- a/pkgs/development/libraries/kdsoap/default.nix
+++ b/pkgs/development/libraries/kdsoap/default.nix
@@ -54,6 +54,6 @@ stdenv.mkDerivation rec {
       gpl3
       lgpl21
     ];
-    maintainers = [ maintainers.ttuegel ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/libraries/pcre2/default.nix b/pkgs/development/libraries/pcre2/default.nix
index 10b90dd98186..67a638d378c3 100644
--- a/pkgs/development/libraries/pcre2/default.nix
+++ b/pkgs/development/libraries/pcre2/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.pcre.org/";
     description = "Perl Compatible Regular Expressions";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ ttuegel ];
+    maintainers = [ ];
     platforms = platforms.all;
     pkgConfigModules = [
       "libpcre2-posix"
diff --git a/pkgs/development/libraries/phonon/backends/gstreamer.nix b/pkgs/development/libraries/phonon/backends/gstreamer.nix
index 9b4579318d97..44fe6f6a8491 100644
--- a/pkgs/development/libraries/phonon/backends/gstreamer.nix
+++ b/pkgs/development/libraries/phonon/backends/gstreamer.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation rec {
     homepage = "https://phonon.kde.org/";
     description = "GStreamer backend for Phonon";
     platforms = platforms.linux;
-    maintainers = with maintainers; [ ttuegel ];
+    maintainers = [ ];
     license = licenses.lgpl21;
   };
 }
diff --git a/pkgs/development/libraries/phonon/default.nix b/pkgs/development/libraries/phonon/default.nix
index 2e04bf90440c..ca60c28ddcc9 100644
--- a/pkgs/development/libraries/phonon/default.nix
+++ b/pkgs/development/libraries/phonon/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     mainProgram = "phononsettings";
     license = lib.licenses.lgpl2;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
   };
 
   src = fetchurl {
diff --git a/pkgs/development/libraries/plasma-wayland-protocols/default.nix b/pkgs/development/libraries/plasma-wayland-protocols/default.nix
index 9de688a268bf..2ae7f2db909a 100644
--- a/pkgs/development/libraries/plasma-wayland-protocols/default.nix
+++ b/pkgs/development/libraries/plasma-wayland-protocols/default.nix
@@ -23,6 +23,6 @@ mkDerivation rec {
     description = "Plasma Wayland Protocols";
     license = lib.licenses.lgpl21Plus;
     platforms = qtbase.meta.platforms;
-    maintainers = [ lib.maintainers.ttuegel ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/libraries/polkit-qt-1/default.nix b/pkgs/development/libraries/polkit-qt-1/default.nix
index 7d1d8a9d9e92..6282a4df8daf 100644
--- a/pkgs/development/libraries/polkit-qt-1/default.nix
+++ b/pkgs/development/libraries/polkit-qt-1/default.nix
@@ -29,7 +29,7 @@ mkDerivation rec {
 
   meta = {
     description = "Qt wrapper around PolKit";
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
index 04b36cb31536..15e8b3951675 100644
--- a/pkgs/development/libraries/poppler/default.nix
+++ b/pkgs/development/libraries/poppler/default.nix
@@ -185,7 +185,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = with lib.licenses; [ gpl2Plus ];
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
     teams = [ lib.teams.freedesktop ];
   };
 })
diff --git a/pkgs/development/libraries/qca/default.nix b/pkgs/development/libraries/qca/default.nix
index 0412c725079c..c90e541cfe95 100644
--- a/pkgs/development/libraries/qca/default.nix
+++ b/pkgs/development/libraries/qca/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Qt Cryptographic Architecture";
     homepage = "https://invent.kde.org/libraries/qca";
-    maintainers = with maintainers; [ ttuegel ];
+    maintainers = [ ];
     license = licenses.lgpl21Plus;
     platforms = with platforms; unix;
   };
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 57f77518ed55..aad58fe0147a 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -555,7 +555,6 @@ stdenv.mkDerivation (
         ];
         maintainers = with maintainers; [
           qknight
-          ttuegel
           periklis
           bkchr
         ];
diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
index 165b4271c077..3d006251622e 100644
--- a/pkgs/development/libraries/qt-5/qtModule.nix
+++ b/pkgs/development/libraries/qt-5/qtModule.nix
@@ -119,7 +119,6 @@ mkDerivation (
       ];
       maintainers = with maintainers; [
         qknight
-        ttuegel
         periklis
         bkchr
       ];
diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 7f359ebacbdb..70030891890d 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -339,6 +339,6 @@ stdenv.mkDerivation rec {
     license = licenses.bsd3;
     homepage = "https://github.com/OpenMathLib/OpenBLAS";
     platforms = attrNames configs;
-    maintainers = with maintainers; [ ttuegel ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix
index df867ee42121..e5eee15c62aa 100644
--- a/pkgs/development/libraries/science/math/suitesparse/default.nix
+++ b/pkgs/development/libraries/science/math/suitesparse/default.nix
@@ -115,7 +115,7 @@ effectiveStdenv.mkDerivation rec {
       gpl2Plus
       lgpl21Plus
     ];
-    maintainers = with maintainers; [ ttuegel ];
+    maintainers = [ ];
     platforms = with platforms; unix;
   };
 }
diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
index 3f0701ddaa47..228d09e04fa6 100644
--- a/pkgs/tools/inputmethods/ibus/default.nix
+++ b/pkgs/tools/inputmethods/ibus/default.nix
@@ -236,6 +236,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.linux;
     mainProgram = "ibus";
-    maintainers = with lib.maintainers; [ ttuegel ];
+    maintainers = [ ];
   };
 })
