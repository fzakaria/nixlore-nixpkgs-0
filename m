From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop sbruder
Date: Mon, 04 May 2026 14:21:11 +0000
Message-ID: <516527.patch.59bb1d2f81f4@nixpkgs.nixlore.dev>
In-Reply-To: <516527@nixpkgs.nixlore.dev>
References: <516527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516527/commits/59bb1d2f81f4086620be75ea1ffdf65e216d56a3
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix                             | 6 ------
 nixos/tests/invidious.nix                                   | 4 ++--
 pkgs/by-name/fc/fceux/package.nix                           | 2 +-
 pkgs/by-name/ht/httpdirfs/package.nix                       | 1 -
 pkgs/by-name/in/invidious/package.nix                       | 1 -
 pkgs/by-name/li/libusbsio/package.nix                       | 1 -
 pkgs/by-name/pr/prometheus-fritzbox-exporter/package.nix    | 1 -
 pkgs/by-name/va/vapoursynth/package.nix                     | 1 -
 pkgs/development/python-modules/argparse-addons/default.nix | 1 -
 pkgs/development/python-modules/bincopy/default.nix         | 1 -
 .../python-modules/cmsis-pack-manager/default.nix           | 1 -
 pkgs/development/python-modules/hexdump/default.nix         | 1 -
 pkgs/development/python-modules/libusbsio/default.nix       | 1 -
 pkgs/development/python-modules/pyocd/default.nix           | 1 -
 pkgs/development/python-modules/pypemicro/default.nix       | 1 -
 pkgs/development/python-modules/python-flirt/default.nix    | 2 +-
 pkgs/development/python-modules/spsdk/default.nix           | 1 -
 pkgs/development/python-modules/univers/default.nix         | 1 -
 pkgs/tools/misc/antimicrox/default.nix                      | 2 +-
 19 files changed, 5 insertions(+), 25 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 16595996a747..1da2e023242b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24431,12 +24431,6 @@
     githubId = 2320433;
     name = "Sam Boosalis";
   };
-  sbruder = {
-    email = "nixos@sbruder.de";
-    github = "sbruder";
-    githubId = 15986681;
-    name = "Simon Bruder";
-  };
   scandiravian = {
     email = "nixos@scandiravian.com";
     github = "scandiravian";
diff --git a/nixos/tests/invidious.nix b/nixos/tests/invidious.nix
index be091b590358..97086ace4d6b 100644
--- a/nixos/tests/invidious.nix
+++ b/nixos/tests/invidious.nix
@@ -2,8 +2,8 @@
 {
   name = "invidious";
 
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ sbruder ];
+  meta = {
+    maintainers = [ ];
   };
 
   nodes = {
diff --git a/pkgs/by-name/fc/fceux/package.nix b/pkgs/by-name/fc/fceux/package.nix
index efae4a449559..c3857df6eb77 100644
--- a/pkgs/by-name/fc/fceux/package.nix
+++ b/pkgs/by-name/fc/fceux/package.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/TASEmulators/fceux/blob/${finalAttrs.src.rev}/changelog.txt";
     license = with lib.licenses; [ gpl2Plus ];
     mainProgram = "fceux";
-    maintainers = with lib.maintainers; [ sbruder ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/ht/httpdirfs/package.nix b/pkgs/by-name/ht/httpdirfs/package.nix
index 772b3d27149f..7874f816a8d2 100644
--- a/pkgs/by-name/ht/httpdirfs/package.nix
+++ b/pkgs/by-name/ht/httpdirfs/package.nix
@@ -61,7 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Only;
     mainProgram = "httpdirfs";
     maintainers = with lib.maintainers; [
-      sbruder
       schnusch
       anthonyroussel
     ];
diff --git a/pkgs/by-name/in/invidious/package.nix b/pkgs/by-name/in/invidious/package.nix
index 8f0ea00f3e22..af7b702691ea 100644
--- a/pkgs/by-name/in/invidious/package.nix
+++ b/pkgs/by-name/in/invidious/package.nix
@@ -141,7 +141,6 @@ crystal.buildCrystalPackage rec {
     maintainers = with lib.maintainers; [
       _999eagle
       GaetanLepage
-      sbruder
     ];
   };
 }
diff --git a/pkgs/by-name/li/libusbsio/package.nix b/pkgs/by-name/li/libusbsio/package.nix
index 14fa09de3a44..5a0259f6aa0d 100644
--- a/pkgs/by-name/li/libusbsio/package.nix
+++ b/pkgs/by-name/li/libusbsio/package.nix
@@ -54,7 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       frogamic
-      sbruder
     ];
   };
 })
diff --git a/pkgs/by-name/pr/prometheus-fritzbox-exporter/package.nix b/pkgs/by-name/pr/prometheus-fritzbox-exporter/package.nix
index bac06e822e67..bd4f72c9e029 100644
--- a/pkgs/by-name/pr/prometheus-fritzbox-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-fritzbox-exporter/package.nix
@@ -30,7 +30,6 @@ buildGoModule {
     maintainers = with lib.maintainers; [
       bachp
       flokli
-      sbruder
     ];
   };
 }
diff --git a/pkgs/by-name/va/vapoursynth/package.nix b/pkgs/by-name/va/vapoursynth/package.nix
index b4ceb354c689..b6087c77a277 100644
--- a/pkgs/by-name/va/vapoursynth/package.nix
+++ b/pkgs/by-name/va/vapoursynth/package.nix
@@ -113,7 +113,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
       rnhmjoj
-      sbruder
       snaki
     ];
     mainProgram = "vspipe";
diff --git a/pkgs/development/python-modules/argparse-addons/default.nix b/pkgs/development/python-modules/argparse-addons/default.nix
index ac1645ab1a48..c016f730db20 100644
--- a/pkgs/development/python-modules/argparse-addons/default.nix
+++ b/pkgs/development/python-modules/argparse-addons/default.nix
@@ -23,7 +23,6 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       frogamic
-      sbruder
     ];
   };
 }
diff --git a/pkgs/development/python-modules/bincopy/default.nix b/pkgs/development/python-modules/bincopy/default.nix
index 29c1ff813dd7..7e4d03c503e9 100644
--- a/pkgs/development/python-modules/bincopy/default.nix
+++ b/pkgs/development/python-modules/bincopy/default.nix
@@ -32,7 +32,6 @@ buildPythonPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       frogamic
-      sbruder
     ];
   };
 })
diff --git a/pkgs/development/python-modules/cmsis-pack-manager/default.nix b/pkgs/development/python-modules/cmsis-pack-manager/default.nix
index c6cbbb518b01..b18b97530659 100644
--- a/pkgs/development/python-modules/cmsis-pack-manager/default.nix
+++ b/pkgs/development/python-modules/cmsis-pack-manager/default.nix
@@ -69,7 +69,6 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       frogamic
-      sbruder
     ];
   };
 }
diff --git a/pkgs/development/python-modules/hexdump/default.nix b/pkgs/development/python-modules/hexdump/default.nix
index 1009169bd5b7..54b83f811da7 100644
--- a/pkgs/development/python-modules/hexdump/default.nix
+++ b/pkgs/development/python-modules/hexdump/default.nix
@@ -35,7 +35,6 @@ buildPythonPackage rec {
     license = lib.licenses.publicDomain;
     maintainers = with lib.maintainers; [
       frogamic
-      sbruder
     ];
   };
 }
diff --git a/pkgs/development/python-modules/libusbsio/default.nix b/pkgs/development/python-modules/libusbsio/default.nix
index 4923a764a72d..db0817437cbf 100644
--- a/pkgs/development/python-modules/libusbsio/default.nix
+++ b/pkgs/development/python-modules/libusbsio/default.nix
@@ -37,7 +37,6 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       frogamic
-      sbruder
     ];
   };
 }
diff --git a/pkgs/development/python-modules/pyocd/default.nix b/pkgs/development/python-modules/pyocd/default.nix
index 50712f5bdc93..1d0817aeb9d8 100644
--- a/pkgs/development/python-modules/pyocd/default.nix
+++ b/pkgs/development/python-modules/pyocd/default.nix
@@ -83,7 +83,6 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       frogamic
-      sbruder
     ];
   };
 }
diff --git a/pkgs/development/python-modules/pypemicro/default.nix b/pkgs/development/python-modules/pypemicro/default.nix
index 1b6c53bed331..0a98fe5ee57a 100644
--- a/pkgs/development/python-modules/pypemicro/default.nix
+++ b/pkgs/development/python-modules/pypemicro/default.nix
@@ -29,7 +29,6 @@ buildPythonPackage rec {
     ]; # it includes shared libraries for which no license is available (https://github.com/NXPmicro/pypemicro/issues/10)
     maintainers = with lib.maintainers; [
       frogamic
-      sbruder
     ];
   };
 }
diff --git a/pkgs/development/python-modules/python-flirt/default.nix b/pkgs/development/python-modules/python-flirt/default.nix
index 06ec3450fb3a..36578c6aa841 100644
--- a/pkgs/development/python-modules/python-flirt/default.nix
+++ b/pkgs/development/python-modules/python-flirt/default.nix
@@ -45,6 +45,6 @@ buildPythonPackage rec {
     description = "Python library for parsing, compiling, and matching Fast Library Identification and Recognition Technology (FLIRT) signatures";
     homepage = "https://github.com/williballenthin/lancelot/tree/master/pyflirt";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ sbruder ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
index 2767a31d0702..f80729609dfa 100644
--- a/pkgs/development/python-modules/spsdk/default.nix
+++ b/pkgs/development/python-modules/spsdk/default.nix
@@ -148,7 +148,6 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       frogamic
-      sbruder
     ];
     mainProgram = "spsdk";
   };
diff --git a/pkgs/development/python-modules/univers/default.nix b/pkgs/development/python-modules/univers/default.nix
index 112b308ba9e0..b34940307b12 100644
--- a/pkgs/development/python-modules/univers/default.nix
+++ b/pkgs/development/python-modules/univers/default.nix
@@ -64,7 +64,6 @@ buildPythonPackage rec {
     ];
     maintainers = with lib.maintainers; [
       armijnhemel
-      sbruder
     ];
   };
 }
diff --git a/pkgs/tools/misc/antimicrox/default.nix b/pkgs/tools/misc/antimicrox/default.nix
index f081649d50ab..9ad2eb2460d8 100644
--- a/pkgs/tools/misc/antimicrox/default.nix
+++ b/pkgs/tools/misc/antimicrox/default.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "GUI for mapping keyboard and mouse controls to a gamepad";
     inherit (src.meta) homepage;
-    maintainers = with lib.maintainers; [ sbruder ];
+    maintainers = [ ];
     license = lib.licenses.gpl3Plus;
     platforms = with lib.platforms; linux;
     mainProgram = "antimicrox";
