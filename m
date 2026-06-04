From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop frogamic
Date: Thu, 04 Jun 2026 12:14:44 +0000
Message-ID: <527944.patch.990286f94136@nixpkgs.nixlore.dev>
In-Reply-To: <527944@nixpkgs.nixlore.dev>
References: <527944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527944/commits/990286f94136fc2634e61fcd785a47177a673442
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix                           | 8 --------
 pkgs/by-name/li/libusbsio/package.nix                     | 3 +--
 pkgs/by-name/ni/nitrokey-udev-rules/package.nix           | 1 -
 pkgs/by-name/qu/quintom-cursor-theme/package.nix          | 2 +-
 pkgs/by-name/sw/swaylock-fancy/package.nix                | 2 +-
 .../python-modules/argparse-addons/default.nix            | 3 +--
 pkgs/development/python-modules/bincopy/default.nix       | 3 +--
 .../python-modules/cmsis-pack-manager/default.nix         | 3 +--
 pkgs/development/python-modules/hexdump/default.nix       | 3 +--
 pkgs/development/python-modules/libusbsio/default.nix     | 3 +--
 pkgs/development/python-modules/nethsm/default.nix        | 2 +-
 pkgs/development/python-modules/nkdfu/default.nix         | 2 +-
 pkgs/development/python-modules/pynitrokey/default.nix    | 1 -
 pkgs/development/python-modules/pyocd/default.nix         | 3 +--
 pkgs/development/python-modules/pypemicro/default.nix     | 3 +--
 pkgs/development/python-modules/pyudev/default.nix        | 2 +-
 pkgs/development/python-modules/spsdk/default.nix         | 3 +--
 17 files changed, 14 insertions(+), 33 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4b1d2605a139..22afcb56cdaf 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9378,14 +9378,6 @@
     githubId = 1943632;
     name = "fro_ozen";
   };
-  frogamic = {
-    email = "frogamic@protonmail.com";
-    github = "frogamic";
-    githubId = 10263813;
-    name = "Dominic Shelton";
-    matrix = "@frogamic:beeper.com";
-    keys = [ { fingerprint = "779A 7CA8 D51C C53A 9C51  43F7 AAE0 70F0 67EC 00A5"; } ];
-  };
   frontear = {
     name = "Ali Rizvi";
     email = "perm-iterate-0b@icloud.com";
diff --git a/pkgs/by-name/li/libusbsio/package.nix b/pkgs/by-name/li/libusbsio/package.nix
index 5a0259f6aa0d..99af3eec1a9f 100644
--- a/pkgs/by-name/li/libusbsio/package.nix
+++ b/pkgs/by-name/li/libusbsio/package.nix
@@ -52,8 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library for communicating with devices connected via the USB bridge on LPC-Link2 and MCU-Link debug probes on supported NXP microcontroller evaluation boards";
     platforms = lib.platforms.all;
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      frogamic
+    maintainers = [
     ];
   };
 })
diff --git a/pkgs/by-name/ni/nitrokey-udev-rules/package.nix b/pkgs/by-name/ni/nitrokey-udev-rules/package.nix
index 90b6e74f0226..ee66ef3a3618 100644
--- a/pkgs/by-name/ni/nitrokey-udev-rules/package.nix
+++ b/pkgs/by-name/ni/nitrokey-udev-rules/package.nix
@@ -41,7 +41,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Nitrokey/nitrokey-udev-rules";
     license = [ lib.licenses.cc0 ];
     maintainers = with lib.maintainers; [
-      frogamic
       robinkrahl
     ];
   };
diff --git a/pkgs/by-name/qu/quintom-cursor-theme/package.nix b/pkgs/by-name/qu/quintom-cursor-theme/package.nix
index 9ba6e8588fdc..e34ed9bfd41b 100644
--- a/pkgs/by-name/qu/quintom-cursor-theme/package.nix
+++ b/pkgs/by-name/qu/quintom-cursor-theme/package.nix
@@ -30,6 +30,6 @@ stdenvNoCC.mkDerivation {
       cc-by-sa-40
       gpl3Only
     ];
-    maintainers = with lib.maintainers; [ frogamic ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/sw/swaylock-fancy/package.nix b/pkgs/by-name/sw/swaylock-fancy/package.nix
index a63cf6232ee7..3193d5b6c685 100644
--- a/pkgs/by-name/sw/swaylock-fancy/package.nix
+++ b/pkgs/by-name/sw/swaylock-fancy/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation {
     homepage = "https://github.com/Big-B/swaylock-fancy";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ frogamic ];
+    maintainers = [ ];
     inherit mainProgram;
   };
 }
diff --git a/pkgs/development/python-modules/argparse-addons/default.nix b/pkgs/development/python-modules/argparse-addons/default.nix
index c016f730db20..5c02a127ad94 100644
--- a/pkgs/development/python-modules/argparse-addons/default.nix
+++ b/pkgs/development/python-modules/argparse-addons/default.nix
@@ -21,8 +21,7 @@ buildPythonPackage rec {
     description = "Additional Python argparse types and actions";
     homepage = "https://github.com/eerimoq/argparse_addons";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      frogamic
+    maintainers = [
     ];
   };
 }
diff --git a/pkgs/development/python-modules/bincopy/default.nix b/pkgs/development/python-modules/bincopy/default.nix
index a300cfbbb3b6..561ee88cbd61 100644
--- a/pkgs/development/python-modules/bincopy/default.nix
+++ b/pkgs/development/python-modules/bincopy/default.nix
@@ -30,8 +30,7 @@ buildPythonPackage (finalAttrs: {
     mainProgram = "bincopy";
     homepage = "https://github.com/eerimoq/bincopy";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      frogamic
+    maintainers = [
     ];
   };
 })
diff --git a/pkgs/development/python-modules/cmsis-pack-manager/default.nix b/pkgs/development/python-modules/cmsis-pack-manager/default.nix
index b18b97530659..5d33a3f072a0 100644
--- a/pkgs/development/python-modules/cmsis-pack-manager/default.nix
+++ b/pkgs/development/python-modules/cmsis-pack-manager/default.nix
@@ -67,8 +67,7 @@ buildPythonPackage rec {
     description = "Rust and Python module for handling CMSIS Pack files";
     homepage = "https://github.com/pyocd/cmsis-pack-manager";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      frogamic
+    maintainers = [
     ];
   };
 }
diff --git a/pkgs/development/python-modules/hexdump/default.nix b/pkgs/development/python-modules/hexdump/default.nix
index 54b83f811da7..12e8c92b5a89 100644
--- a/pkgs/development/python-modules/hexdump/default.nix
+++ b/pkgs/development/python-modules/hexdump/default.nix
@@ -33,8 +33,7 @@ buildPythonPackage rec {
     description = "Library to dump binary data to hex format and restore from there";
     homepage = "https://pypi.org/project/hexdump/"; # BitBucket site returns 404
     license = lib.licenses.publicDomain;
-    maintainers = with lib.maintainers; [
-      frogamic
+    maintainers = [
     ];
   };
 }
diff --git a/pkgs/development/python-modules/libusbsio/default.nix b/pkgs/development/python-modules/libusbsio/default.nix
index db0817437cbf..5255924f6526 100644
--- a/pkgs/development/python-modules/libusbsio/default.nix
+++ b/pkgs/development/python-modules/libusbsio/default.nix
@@ -35,8 +35,7 @@ buildPythonPackage rec {
     description = "LIBUSBSIO Host Library for USB Enabled MCUs";
     homepage = "https://www.nxp.com/design/design-center/software/development-software/libusbsio-host-library-for-usb-enabled-mcus:LIBUSBSIO";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      frogamic
+    maintainers = [
     ];
   };
 }
diff --git a/pkgs/development/python-modules/nethsm/default.nix b/pkgs/development/python-modules/nethsm/default.nix
index 181bf074437e..fda4f56a015f 100644
--- a/pkgs/development/python-modules/nethsm/default.nix
+++ b/pkgs/development/python-modules/nethsm/default.nix
@@ -58,6 +58,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/Nitrokey/nethsm-sdk-py";
     changelog = "https://github.com/Nitrokey/nethsm-sdk-py/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ frogamic ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/nkdfu/default.nix b/pkgs/development/python-modules/nkdfu/default.nix
index 689402ea82d6..2d7bc5fd774f 100644
--- a/pkgs/development/python-modules/nkdfu/default.nix
+++ b/pkgs/development/python-modules/nkdfu/default.nix
@@ -38,6 +38,6 @@ buildPythonPackage rec {
     mainProgram = "nkdfu";
     homepage = "https://github.com/Nitrokey/nkdfu";
     license = with lib.licenses; [ gpl2Only ];
-    maintainers = with lib.maintainers; [ frogamic ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pynitrokey/default.nix b/pkgs/development/python-modules/pynitrokey/default.nix
index f9af996cd911..4fd75b845bea 100644
--- a/pkgs/development/python-modules/pynitrokey/default.nix
+++ b/pkgs/development/python-modules/pynitrokey/default.nix
@@ -89,7 +89,6 @@ buildPythonPackage {
       mit
     ];
     maintainers = with lib.maintainers; [
-      frogamic
       panicgh
     ];
     inherit mainProgram;
diff --git a/pkgs/development/python-modules/pyocd/default.nix b/pkgs/development/python-modules/pyocd/default.nix
index 1d0817aeb9d8..621e520b0862 100644
--- a/pkgs/development/python-modules/pyocd/default.nix
+++ b/pkgs/development/python-modules/pyocd/default.nix
@@ -81,8 +81,7 @@ buildPythonPackage rec {
     downloadPage = "https://github.com/pyocd/pyOCD";
     homepage = "https://pyocd.io";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      frogamic
+    maintainers = [
     ];
   };
 }
diff --git a/pkgs/development/python-modules/pypemicro/default.nix b/pkgs/development/python-modules/pypemicro/default.nix
index 0a98fe5ee57a..33abb30743f2 100644
--- a/pkgs/development/python-modules/pypemicro/default.nix
+++ b/pkgs/development/python-modules/pypemicro/default.nix
@@ -27,8 +27,7 @@ buildPythonPackage rec {
       bsd3
       unfree
     ]; # it includes shared libraries for which no license is available (https://github.com/NXPmicro/pypemicro/issues/10)
-    maintainers = with lib.maintainers; [
-      frogamic
+    maintainers = [
     ];
   };
 }
diff --git a/pkgs/development/python-modules/pyudev/default.nix b/pkgs/development/python-modules/pyudev/default.nix
index f7975cfbb389..2f19c2cb1df5 100644
--- a/pkgs/development/python-modules/pyudev/default.nix
+++ b/pkgs/development/python-modules/pyudev/default.nix
@@ -51,6 +51,6 @@ buildPythonPackage (finalAttrs: {
     description = "Pure Python libudev binding";
     changelog = "https://github.com/pyudev/pyudev/blob/v${finalAttrs.version}/CHANGES.rst";
     license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ frogamic ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
index f80729609dfa..7756631eaee8 100644
--- a/pkgs/development/python-modules/spsdk/default.nix
+++ b/pkgs/development/python-modules/spsdk/default.nix
@@ -146,8 +146,7 @@ buildPythonPackage rec {
     description = "NXP Secure Provisioning SDK";
     homepage = "https://github.com/nxp-mcuxpresso/spsdk";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      frogamic
+    maintainers = [
     ];
     mainProgram = "spsdk";
   };
