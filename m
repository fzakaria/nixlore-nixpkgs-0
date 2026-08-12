From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: Drop a lot of my maintainership
Date: Wed, 12 Aug 2026 14:33:29 +0000
Message-ID: <551903.patch.5a6d0ee97697@nixpkgs.nixlore.dev>
In-Reply-To: <551903@nixpkgs.nixlore.dev>
References: <551903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551903/commits/5a6d0ee97697d52a036989119ddb7e8d81d23c8e
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not have the time or energy to handle all of this. Let alone my
GitHub notifications. This PR is in good faith and does not refer to
anything community-related. I will keep on doing nixpkgs work but the
pile of shame (let's call it that) needs to be cleaned. Thanks to
@mweinelt which whom I had a discussion and who made me aware of this
issue.
---
 pkgs/applications/editors/vim/common.nix                 | 1 -
 pkgs/build-support/kernel/make-initrd-ng-tool.nix        | 1 -
 pkgs/by-name/as/asterisk-module-sccp/package.nix         | 2 +-
 pkgs/by-name/ci/cidrgrep/package.nix                     | 2 +-
 pkgs/by-name/dr/dragon-drop/package.nix                  | 5 +----
 pkgs/by-name/fl/flexoptix-app/package.nix                | 5 +----
 pkgs/by-name/ge/geoipupdate/package.nix                  | 5 +----
 pkgs/by-name/ic/icinga2/package.nix                      | 5 +----
 pkgs/by-name/le/left4gore-bin/package.nix                | 2 +-
 pkgs/by-name/li/libmaxminddb/package.nix                 | 5 +----
 pkgs/by-name/li/libspf2/package.nix                      | 1 -
 pkgs/by-name/nu/nullidentdmod/package.nix                | 2 +-
 pkgs/by-name/op/opendmarc/package.nix                    | 5 +----
 pkgs/by-name/op/openldap/package.nix                     | 1 -
 pkgs/by-name/pr/prototypejs/package.nix                  | 2 +-
 pkgs/by-name/q/q/package.nix                             | 2 +-
 pkgs/by-name/ra/raspberrypi-eeprom/package.nix           | 5 +----
 pkgs/by-name/sc/schema2ldif/package.nix                  | 2 +-
 pkgs/by-name/sc/scriptaculous/package.nix                | 2 +-
 pkgs/by-name/si/sieve-connect/package.nix                | 2 +-
 pkgs/by-name/sm/smarty3-i18n/package.nix                 | 2 +-
 pkgs/by-name/sm/smarty3/package.nix                      | 2 +-
 pkgs/by-name/tt/tt-rss-theme-feedly/package.nix          | 2 +-
 pkgs/by-name/un/unifi-protect-backup/package.nix         | 5 +----
 pkgs/by-name/wi/wimboot/package.nix                      | 5 +----
 pkgs/by-name/xc/xcowsay/package.nix                      | 2 +-
 pkgs/development/php-packages/maxminddb/default.nix      | 9 ++-------
 .../python-modules/bitvector-for-humans/default.nix      | 5 +----
 .../python-modules/busylight-for-humans/default.nix      | 5 +----
 .../python-modules/pyTelegramBotAPI/default.nix          | 2 +-
 pkgs/servers/icingaweb2/default.nix                      | 5 +----
 pkgs/servers/icingaweb2/ipl.nix                          | 5 +----
 pkgs/servers/icingaweb2/theme-april/default.nix          | 2 +-
 pkgs/servers/icingaweb2/theme-lsd/default.nix            | 2 +-
 pkgs/servers/icingaweb2/theme-particles/default.nix      | 2 +-
 pkgs/servers/icingaweb2/theme-snow/default.nix           | 2 +-
 pkgs/servers/icingaweb2/theme-spring/default.nix         | 2 +-
 pkgs/servers/icingaweb2/theme-unicorn/default.nix        | 2 +-
 pkgs/servers/icingaweb2/thirdparty.nix                   | 5 +----
 pkgs/servers/nextcloud/notify_push.nix                   | 5 +----
 pkgs/servers/rainloop/default.nix                        | 2 +-
 41 files changed, 38 insertions(+), 92 deletions(-)

diff --git a/pkgs/applications/editors/vim/common.nix b/pkgs/applications/editors/vim/common.nix
index f336ecbced79..c2fc4ba41814 100644
--- a/pkgs/applications/editors/vim/common.nix
+++ b/pkgs/applications/editors/vim/common.nix
@@ -44,7 +44,6 @@ rec {
     homepage = "https://www.vim.org";
     license = lib.licenses.vim;
     maintainers = with lib.maintainers; [
-      das_j
       equirosa
       philiptaron
     ];
diff --git a/pkgs/build-support/kernel/make-initrd-ng-tool.nix b/pkgs/build-support/kernel/make-initrd-ng-tool.nix
index c373530285c7..2b765682780d 100644
--- a/pkgs/build-support/kernel/make-initrd-ng-tool.nix
+++ b/pkgs/build-support/kernel/make-initrd-ng-tool.nix
@@ -16,7 +16,6 @@ rustPlatform.buildRustPackage {
     description = "Tool for copying binaries and their dependencies";
     mainProgram = "make-initrd-ng";
     maintainers = with lib.maintainers; [
-      das_j
       elvishjerricco
       k900
     ];
diff --git a/pkgs/by-name/as/asterisk-module-sccp/package.nix b/pkgs/by-name/as/asterisk-module-sccp/package.nix
index 32952fc436b2..8f6336033b44 100644
--- a/pkgs/by-name/as/asterisk-module-sccp/package.nix
+++ b/pkgs/by-name/as/asterisk-module-sccp/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Replacement for the SCCP channel driver in Asterisk";
     homepage = "https://github.com/chan-sccp/chan-sccp";
     license = lib.licenses.gpl1Only;
-    maintainers = with lib.maintainers; [ das_j ];
+    maintainers = [ ];
     # https://github.com/chan-sccp/chan-sccp/issues/609
     broken = lib.versionAtLeast (lib.getVersion asterisk) "21";
   };
diff --git a/pkgs/by-name/ci/cidrgrep/package.nix b/pkgs/by-name/ci/cidrgrep/package.nix
index 4138935d5b4f..4f160b86f0b4 100644
--- a/pkgs/by-name/ci/cidrgrep/package.nix
+++ b/pkgs/by-name/ci/cidrgrep/package.nix
@@ -26,6 +26,6 @@ buildGoModule {
     homepage = "https://github.com/tomdoherty/cidrgrep";
     mainProgram = "cidrgrep";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ das_j ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/dr/dragon-drop/package.nix b/pkgs/by-name/dr/dragon-drop/package.nix
index a0ddcb95e703..43fbd81d964e 100644
--- a/pkgs/by-name/dr/dragon-drop/package.nix
+++ b/pkgs/by-name/dr/dragon-drop/package.nix
@@ -30,10 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Simple drag-and-drop source/sink for X or Wayland (called dragon in upstream)";
     homepage = "https://github.com/mwh/dragon";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      das_j
-      panicrune
-    ];
+    maintainers = with lib.maintainers; [ panicrune ];
     mainProgram = "dragon-drop";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/fl/flexoptix-app/package.nix b/pkgs/by-name/fl/flexoptix-app/package.nix
index d10bf8ef1db7..4ab964d27674 100644
--- a/pkgs/by-name/fl/flexoptix-app/package.nix
+++ b/pkgs/by-name/fl/flexoptix-app/package.nix
@@ -70,10 +70,7 @@ appimageTools.wrapAppImage {
     homepage = "https://www.flexoptix.net";
     changelog = "https://www.flexoptix.net/en/flexoptix-app/?os=linux#flexapp__modal__changelog";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [
-      das_j
-      helsinki-Jo
-    ];
+    maintainers = with lib.maintainers; [ helsinki-Jo ];
     platforms = [ "x86_64-linux" ];
   };
 }
diff --git a/pkgs/by-name/ge/geoipupdate/package.nix b/pkgs/by-name/ge/geoipupdate/package.nix
index 7ee20c77422c..6f46433fb5f0 100644
--- a/pkgs/by-name/ge/geoipupdate/package.nix
+++ b/pkgs/by-name/ge/geoipupdate/package.nix
@@ -25,10 +25,7 @@ buildGoModule (finalAttrs: {
     description = "Automatic GeoIP database updater";
     homepage = "https://github.com/maxmind/geoipupdate";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      das_j
-      helsinki-Jo
-    ];
+    maintainers = with lib.maintainers; [ helsinki-Jo ];
     mainProgram = "geoipupdate";
   };
 })
diff --git a/pkgs/by-name/ic/icinga2/package.nix b/pkgs/by-name/ic/icinga2/package.nix
index 0f75802365bd..89d1240705ed 100644
--- a/pkgs/by-name/ic/icinga2/package.nix
+++ b/pkgs/by-name/ic/icinga2/package.nix
@@ -143,9 +143,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.icinga.com";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      das_j
-      helsinki-Jo
-    ];
+    maintainers = with lib.maintainers; [ helsinki-Jo ];
   };
 })
diff --git a/pkgs/by-name/le/left4gore-bin/package.nix b/pkgs/by-name/le/left4gore-bin/package.nix
index c62d76442632..d86e0ccbd321 100644
--- a/pkgs/by-name/le/left4gore-bin/package.nix
+++ b/pkgs/by-name/le/left4gore-bin/package.nix
@@ -50,6 +50,6 @@ stdenvNoCC.mkDerivation {
     homepage = "http://www.left4gore.com";
     description = "Memory patcher which adds the gore back into Left 4 Dead 2";
     license = lib.licenses.unfree; # Probably the best choice
-    maintainers = with lib.maintainers; [ das_j ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/li/libmaxminddb/package.nix b/pkgs/by-name/li/libmaxminddb/package.nix
index 950502c06d38..cebee40e1d84 100644
--- a/pkgs/by-name/li/libmaxminddb/package.nix
+++ b/pkgs/by-name/li/libmaxminddb/package.nix
@@ -18,10 +18,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/maxmind/libmaxminddb";
     license = lib.licenses.asl20;
     mainProgram = "mmdblookup";
-    maintainers = with lib.maintainers; [
-      das_j
-      helsinki-Jo
-    ];
+    maintainers = with lib.maintainers; [ helsinki-Jo ];
     platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/li/libspf2/package.nix b/pkgs/by-name/li/libspf2/package.nix
index 3873102de1b6..500a30d8d778 100644
--- a/pkgs/by-name/li/libspf2/package.nix
+++ b/pkgs/by-name/li/libspf2/package.nix
@@ -41,7 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
       bsd2
     ];
     maintainers = with lib.maintainers; [
-      das_j
       euxane
       helsinki-Jo
     ];
diff --git a/pkgs/by-name/nu/nullidentdmod/package.nix b/pkgs/by-name/nu/nullidentdmod/package.nix
index 170686f4bcdf..0516d7441f0f 100644
--- a/pkgs/by-name/nu/nullidentdmod/package.nix
+++ b/pkgs/by-name/nu/nullidentdmod/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "nullidentdmod";
     license = lib.licenses.gpl2Plus;
     homepage = "https://github.com/Ranthrall/nullidentdmod";
-    maintainers = with lib.maintainers; [ das_j ];
+    maintainers = [ ];
     platforms = lib.platforms.linux; # Must be run by systemd
   };
 })
diff --git a/pkgs/by-name/op/opendmarc/package.nix b/pkgs/by-name/op/opendmarc/package.nix
index 66e04b4f42b4..b7705ce03251 100644
--- a/pkgs/by-name/op/opendmarc/package.nix
+++ b/pkgs/by-name/op/opendmarc/package.nix
@@ -70,9 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
       bsd3
       sendmail
     ];
-    maintainers = with lib.maintainers; [
-      das_j
-      helsinki-Jo
-    ];
+    maintainers = with lib.maintainers; [ helsinki-Jo ];
   };
 })
diff --git a/pkgs/by-name/op/openldap/package.nix b/pkgs/by-name/op/openldap/package.nix
index 7499f3a6fd16..df6e76264902 100644
--- a/pkgs/by-name/op/openldap/package.nix
+++ b/pkgs/by-name/op/openldap/package.nix
@@ -168,7 +168,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.openldap;
     maintainers = with lib.maintainers; [
       conni2461
-      das_j
       helsinki-Jo
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/pr/prototypejs/package.nix b/pkgs/by-name/pr/prototypejs/package.nix
index d9db3009327a..4012864b0b41 100644
--- a/pkgs/by-name/pr/prototypejs/package.nix
+++ b/pkgs/by-name/pr/prototypejs/package.nix
@@ -19,6 +19,6 @@ fetchurl (finalAttrs: {
     homepage = "http://prototypejs.org/";
     downloadPage = "http://prototypejs.org/download/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ das_j ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/q/q/package.nix b/pkgs/by-name/q/q/package.nix
index 8c2139b33854..2e0df6ec74dd 100644
--- a/pkgs/by-name/q/q/package.nix
+++ b/pkgs/by-name/q/q/package.nix
@@ -29,7 +29,7 @@ buildGoModule (finalAttrs: {
     description = "Tiny and feature-rich command line DNS client with support for UDP, TCP, DoT, DoH, DoQ, and ODoH";
     homepage = "https://github.com/natesales/q";
     license = lib.licenses.gpl3Only;
-    maintainers = [ lib.maintainers.das_j ];
+    maintainers = [ ];
     mainProgram = "q";
   };
 })
diff --git a/pkgs/by-name/ra/raspberrypi-eeprom/package.nix b/pkgs/by-name/ra/raspberrypi-eeprom/package.nix
index 45c577bc94af..30a67deb1771 100644
--- a/pkgs/by-name/ra/raspberrypi-eeprom/package.nix
+++ b/pkgs/by-name/ra/raspberrypi-eeprom/package.nix
@@ -77,10 +77,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       bsd3
       unfreeRedistributableFirmware
     ];
-    maintainers = with lib.maintainers; [
-      das_j
-      Luflosi
-    ];
+    maintainers = with lib.maintainers; [ Luflosi ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/sc/schema2ldif/package.nix b/pkgs/by-name/sc/schema2ldif/package.nix
index e93d12b9c197..35a9a8a30dd8 100644
--- a/pkgs/by-name/sc/schema2ldif/package.nix
+++ b/pkgs/by-name/sc/schema2ldif/package.nix
@@ -43,6 +43,6 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://www.fusiondirectory.org/schema2ldif-project-and-components/";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ das_j ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/sc/scriptaculous/package.nix b/pkgs/by-name/sc/scriptaculous/package.nix
index 1d7d13497e29..d5bc8f4cac1f 100644
--- a/pkgs/by-name/sc/scriptaculous/package.nix
+++ b/pkgs/by-name/sc/scriptaculous/package.nix
@@ -32,6 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://script.aculo.us/";
     downloadPage = "https://script.aculo.us/dist/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ das_j ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/si/sieve-connect/package.nix b/pkgs/by-name/si/sieve-connect/package.nix
index 6e9f76d02c45..d21649145323 100644
--- a/pkgs/by-name/si/sieve-connect/package.nix
+++ b/pkgs/by-name/si/sieve-connect/package.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/philpennock/sieve-connect";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ das_j ];
+    maintainers = [ ];
     mainProgram = "sieve-connect";
   };
 })
diff --git a/pkgs/by-name/sm/smarty3-i18n/package.nix b/pkgs/by-name/sm/smarty3-i18n/package.nix
index 55629df7288c..28043bf20016 100644
--- a/pkgs/by-name/sm/smarty3-i18n/package.nix
+++ b/pkgs/by-name/sm/smarty3-i18n/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "gettext for the smarty3 framework";
     license = lib.licenses.lgpl21;
     homepage = "https://github.com/kikimosha/smarty3-i18n";
-    maintainers = with lib.maintainers; [ das_j ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/sm/smarty3/package.nix b/pkgs/by-name/sm/smarty3/package.nix
index 5d249ce1515a..7a296ec7dc27 100644
--- a/pkgs/by-name/sm/smarty3/package.nix
+++ b/pkgs/by-name/sm/smarty3/package.nix
@@ -30,6 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://www.smarty.net";
     license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ das_j ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/tt/tt-rss-theme-feedly/package.nix b/pkgs/by-name/tt/tt-rss-theme-feedly/package.nix
index 719313b1aaef..d0c188ea195a 100644
--- a/pkgs/by-name/tt/tt-rss-theme-feedly/package.nix
+++ b/pkgs/by-name/tt/tt-rss-theme-feedly/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Feedly theme for Tiny Tiny RSS";
     license = lib.licenses.mit;
     homepage = "https://github.com/levito/tt-rss-feedly-theme";
-    maintainers = with lib.maintainers; [ das_j ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/un/unifi-protect-backup/package.nix b/pkgs/by-name/un/unifi-protect-backup/package.nix
index 11fd112a6732..fe92711bd6d4 100644
--- a/pkgs/by-name/un/unifi-protect-backup/package.nix
+++ b/pkgs/by-name/un/unifi-protect-backup/package.nix
@@ -55,10 +55,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/ep1cman/unifi-protect-backup";
     changelog = "https://github.com/ep1cman/unifi-protect-backup/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      das_j
-      helsinki-Jo
-    ];
+    maintainers = with lib.maintainers; [ helsinki-Jo ];
     mainProgram = "unifi-protect-backup";
   };
 })
diff --git a/pkgs/by-name/wi/wimboot/package.nix b/pkgs/by-name/wi/wimboot/package.nix
index 8f9fd64d3d0d..ee54802f584a 100644
--- a/pkgs/by-name/wi/wimboot/package.nix
+++ b/pkgs/by-name/wi/wimboot/package.nix
@@ -37,10 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Windows Imaging Format bootloader";
     changelog = "https://github.com/ipxe/wimboot/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      das_j
-      helsinki-Jo
-    ];
+    maintainers = with lib.maintainers; [ helsinki-Jo ];
     platforms = [ "x86_64-linux" ];
   };
 })
diff --git a/pkgs/by-name/xc/xcowsay/package.nix b/pkgs/by-name/xc/xcowsay/package.nix
index 04c327d82c62..bb1ddac48097 100644
--- a/pkgs/by-name/xc/xcowsay/package.nix
+++ b/pkgs/by-name/xc/xcowsay/package.nix
@@ -46,6 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.doof.me.uk/xcowsay";
     description = "Tool to display a cute cow and messages";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ das_j ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/php-packages/maxminddb/default.nix b/pkgs/development/php-packages/maxminddb/default.nix
index 185ddaeaa650..aa73d0121c73 100644
--- a/pkgs/development/php-packages/maxminddb/default.nix
+++ b/pkgs/development/php-packages/maxminddb/default.nix
@@ -28,12 +28,7 @@ buildPecl {
     description = "C extension that is a drop-in replacement for MaxMind\\Db\\Reader";
     license = lib.licenses.asl20;
     homepage = "https://github.com/maxmind/MaxMind-DB-Reader-php";
-    maintainers = with lib.maintainers; [
-      das_j
-      helsinki-Jo
-    ];
-    teams = [
-      lib.teams.php
-    ];
+    maintainers = with lib.maintainers; [ helsinki-Jo ];
+    teams = [ lib.teams.php ];
   };
 }
diff --git a/pkgs/development/python-modules/bitvector-for-humans/default.nix b/pkgs/development/python-modules/bitvector-for-humans/default.nix
index 725fd141fa4f..91f837124f75 100644
--- a/pkgs/development/python-modules/bitvector-for-humans/default.nix
+++ b/pkgs/development/python-modules/bitvector-for-humans/default.nix
@@ -36,9 +36,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/JnyJny/bitvector";
     description = "This simple bit vector implementation aims to make addressing single bits a little less fiddly";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      das_j
-      helsinki-Jo
-    ];
+    maintainers = with lib.maintainers; [ helsinki-Jo ];
   };
 }
diff --git a/pkgs/development/python-modules/busylight-for-humans/default.nix b/pkgs/development/python-modules/busylight-for-humans/default.nix
index 8d2ed0b0f191..27027f1afb6b 100644
--- a/pkgs/development/python-modules/busylight-for-humans/default.nix
+++ b/pkgs/development/python-modules/busylight-for-humans/default.nix
@@ -69,10 +69,7 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/JnyJny/busylight";
     changelog = "https://github.com/JnyJny/busylight/blob/${finalAttrs.src.tag}/${finalAttrs.src.rootDir}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      das_j
-      helsinki-Jo
-    ];
+    maintainers = with lib.maintainers; [ helsinki-Jo ];
     mainProgram = "busylight";
   };
 })
diff --git a/pkgs/development/python-modules/pyTelegramBotAPI/default.nix b/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
index 219230dd11cf..feafec37b984 100644
--- a/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
+++ b/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
@@ -57,6 +57,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/eternnoir/pyTelegramBotAPI";
     changelog = "https://github.com/eternnoir/pyTelegramBotAPI/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ das_j ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/servers/icingaweb2/default.nix b/pkgs/servers/icingaweb2/default.nix
index 56f11a325080..f07b16daddd4 100644
--- a/pkgs/servers/icingaweb2/default.nix
+++ b/pkgs/servers/icingaweb2/default.nix
@@ -38,10 +38,7 @@ stdenvNoCC.mkDerivation rec {
     '';
     homepage = "https://www.icinga.com/products/icinga-web-2/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      das_j
-      helsinki-Jo
-    ];
+    maintainers = with lib.maintainers; [ helsinki-Jo ];
     mainProgram = "icingacli";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/servers/icingaweb2/ipl.nix b/pkgs/servers/icingaweb2/ipl.nix
index e068d379e3e7..f10aa397da3a 100644
--- a/pkgs/servers/icingaweb2/ipl.nix
+++ b/pkgs/servers/icingaweb2/ipl.nix
@@ -28,9 +28,6 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://github.com/Icinga/icinga-php-library";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      das_j
-      helsinki-Jo
-    ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/servers/icingaweb2/theme-april/default.nix b/pkgs/servers/icingaweb2/theme-april/default.nix
index 3ee96dfb11f7..2e39cccf0b1f 100644
--- a/pkgs/servers/icingaweb2/theme-april/default.nix
+++ b/pkgs/servers/icingaweb2/theme-april/default.nix
@@ -25,6 +25,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/Mikesch-mp/icingaweb2-theme-april";
     license = lib.licenses.publicDomain;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ das_j ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/servers/icingaweb2/theme-lsd/default.nix b/pkgs/servers/icingaweb2/theme-lsd/default.nix
index 5e34bd043e4d..f824fc4ded10 100644
--- a/pkgs/servers/icingaweb2/theme-lsd/default.nix
+++ b/pkgs/servers/icingaweb2/theme-lsd/default.nix
@@ -25,6 +25,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/Mikesch-mp/icingaweb2-theme-lsd";
     license = lib.licenses.publicDomain;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ das_j ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/servers/icingaweb2/theme-particles/default.nix b/pkgs/servers/icingaweb2/theme-particles/default.nix
index 82e76da65ead..20d631827d10 100644
--- a/pkgs/servers/icingaweb2/theme-particles/default.nix
+++ b/pkgs/servers/icingaweb2/theme-particles/default.nix
@@ -25,6 +25,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/Mikesch-mp/icingaweb2-theme-particles";
     license = lib.licenses.publicDomain;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ das_j ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/servers/icingaweb2/theme-snow/default.nix b/pkgs/servers/icingaweb2/theme-snow/default.nix
index 75a18da9d619..0fbcb9db63be 100644
--- a/pkgs/servers/icingaweb2/theme-snow/default.nix
+++ b/pkgs/servers/icingaweb2/theme-snow/default.nix
@@ -31,6 +31,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/Mikesch-mp/icingaweb2-theme-snow";
     license = lib.licenses.publicDomain;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ das_j ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/servers/icingaweb2/theme-spring/default.nix b/pkgs/servers/icingaweb2/theme-spring/default.nix
index d02f376adf54..5d69c27d7fc2 100644
--- a/pkgs/servers/icingaweb2/theme-spring/default.nix
+++ b/pkgs/servers/icingaweb2/theme-spring/default.nix
@@ -25,6 +25,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/Mikesch-mp/icingaweb2-theme-spring";
     license = lib.licenses.publicDomain;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ das_j ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/servers/icingaweb2/theme-unicorn/default.nix b/pkgs/servers/icingaweb2/theme-unicorn/default.nix
index 9cbe14cc8be1..7211114a9d98 100644
--- a/pkgs/servers/icingaweb2/theme-unicorn/default.nix
+++ b/pkgs/servers/icingaweb2/theme-unicorn/default.nix
@@ -47,6 +47,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/Mikesch-mp/icingaweb2-theme-unicorn";
     license = lib.licenses.publicDomain;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ das_j ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/servers/icingaweb2/thirdparty.nix b/pkgs/servers/icingaweb2/thirdparty.nix
index b3321039b135..d0edf98497a7 100644
--- a/pkgs/servers/icingaweb2/thirdparty.nix
+++ b/pkgs/servers/icingaweb2/thirdparty.nix
@@ -28,9 +28,6 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://github.com/Icinga/icinga-php-thirdparty";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      das_j
-      helsinki-Jo
-    ];
+    maintainers = with lib.maintainers; [ helsinki-Jo ];
   };
 }
diff --git a/pkgs/servers/nextcloud/notify_push.nix b/pkgs/servers/nextcloud/notify_push.nix
index 34d2da330b88..36a61e1c0cde 100644
--- a/pkgs/servers/nextcloud/notify_push.nix
+++ b/pkgs/servers/nextcloud/notify_push.nix
@@ -63,9 +63,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/nextcloud/notify_push";
     license = lib.licenses.agpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      das_j
-      helsinki-Jo
-    ];
+    maintainers = with lib.maintainers; [ helsinki-Jo ];
   };
 }
diff --git a/pkgs/servers/rainloop/default.nix b/pkgs/servers/rainloop/default.nix
index aa67022466f8..10ed51bd039a 100644
--- a/pkgs/servers/rainloop/default.nix
+++ b/pkgs/servers/rainloop/default.nix
@@ -71,7 +71,7 @@ let
         downloadPage = "https://github.com/RainLoop/rainloop-webmail/releases";
         license = with lib.licenses; if edition == "" then unfree else agpl3Only;
         platforms = lib.platforms.all;
-        maintainers = with lib.maintainers; [ das_j ];
+        maintainers = [ ];
       };
     };
 in
