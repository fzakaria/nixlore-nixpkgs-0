From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop shamilton
Date: Wed, 21 Jan 2026 23:02:49 +0000
Message-ID: <482468.patch.d7d3b10538a0@nixpkgs.nixlore.dev>
In-Reply-To: <482468@nixpkgs.nixlore.dev>
References: <482468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482468/commits/d7d3b10538a003fd635d191ee0af3035625059eb
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/github-teams.json                      | 1 -
 maintainers/maintainer-list.nix                    | 6 ------
 nixos/modules/programs/openvpn3.nix                | 1 -
 pkgs/applications/editors/formiko/default.nix      | 1 -
 pkgs/applications/misc/googleearth-pro/default.nix | 1 -
 pkgs/applications/misc/ksmoothdock/default.nix     | 1 -
 pkgs/applications/office/semantik/default.nix      | 1 -
 pkgs/applications/radio/cqrlog/default.nix         | 1 -
 pkgs/by-name/bo/boca/package.nix                   | 1 -
 pkgs/by-name/bo/bottles-unwrapped/package.nix      | 1 -
 pkgs/by-name/ci/cicero-tui/package.nix             | 1 -
 pkgs/by-name/ep/eplot/package.nix                  | 1 -
 pkgs/by-name/fo/fontfor/package.nix                | 1 -
 pkgs/by-name/fr/freac/package.nix                  | 1 -
 pkgs/by-name/ha/hal-hardware-analyzer/package.nix  | 1 -
 pkgs/by-name/hs/hsetroot/package.nix               | 1 -
 pkgs/by-name/in/inotify-tools/package.nix          | 1 -
 pkgs/by-name/li/libudev-zero/package.nix           | 1 -
 pkgs/by-name/lx/lxsession/package.nix              | 1 -
 pkgs/by-name/me/melonDS/package.nix                | 1 -
 pkgs/by-name/mu/mutt-wizard/package.nix            | 1 -
 pkgs/by-name/my/mysqltuner/package.nix             | 1 -
 pkgs/by-name/nc/ncgopher/package.nix               | 1 -
 pkgs/by-name/ni/nikto/package.nix                  | 1 -
 pkgs/by-name/nu/numworks-udev-rules/package.nix    | 1 -
 pkgs/by-name/op/openvpn3/package.nix               | 1 -
 pkgs/by-name/pt/ptouch-print/package.nix           | 1 -
 pkgs/by-name/re/remake/package.nix                 | 1 -
 pkgs/by-name/sm/smooth/package.nix                 | 1 -
 pkgs/by-name/sr/srt-live-server/package.nix        | 1 -
 pkgs/by-name/us/usbview/package.nix                | 1 -
 pkgs/by-name/vk/vk-bootstrap/package.nix           | 1 -
 pkgs/by-name/vo/vokoscreen-ng/package.nix          | 1 -
 pkgs/by-name/wa/wasmer/package.nix                 | 1 -
 pkgs/by-name/wi/wiiuse/package.nix                 | 1 -
 pkgs/by-name/xe/xedit/package.nix                  | 1 -
 pkgs/tools/misc/anystyle-cli/default.nix           | 1 -
 pkgs/tools/misc/haste-client/default.nix           | 1 -
 38 files changed, 43 deletions(-)

diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
index 3541414c72ab..7d1a1db4f598 100644
--- a/maintainers/github-teams.json
+++ b/maintainers/github-teams.json
@@ -829,7 +829,6 @@
       "K900": 386765,
       "LunNova": 782440,
       "NickCao": 15247171,
-      "SCOTT-HAMILTON": 24496705,
       "SuperSandro2000": 7258858,
       "bkchr": 5718007,
       "ilya-fedin": 17829319,
diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ef50ebc387ae..7f2c9023fc3b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24066,12 +24066,6 @@
     githubId = 37299109;
     name = "Shakhzod Kudratov";
   };
-  shamilton = {
-    email = "sgn.hamilton@protonmail.com";
-    github = "SCOTT-HAMILTON";
-    githubId = 24496705;
-    name = "Scott Hamilton";
-  };
   ShamrockLee = {
     email = "shamrocklee@posteo.net";
     github = "ShamrockLee";
diff --git a/nixos/modules/programs/openvpn3.nix b/nixos/modules/programs/openvpn3.nix
index 88c2660055c1..e45475ab3c37 100644
--- a/nixos/modules/programs/openvpn3.nix
+++ b/nixos/modules/programs/openvpn3.nix
@@ -128,7 +128,6 @@ in
   };
 
   meta.maintainers = with lib.maintainers; [
-    shamilton
     progrm_jarvis
   ];
 }
diff --git a/pkgs/applications/editors/formiko/default.nix b/pkgs/applications/editors/formiko/default.nix
index 280400d17d26..a67be9d8cc98 100644
--- a/pkgs/applications/editors/formiko/default.nix
+++ b/pkgs/applications/editors/formiko/default.nix
@@ -48,7 +48,6 @@ buildPythonApplication rec {
     description = "reStructuredText editor and live previewer";
     homepage = "https://github.com/ondratu/formiko";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ shamilton ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/misc/googleearth-pro/default.nix b/pkgs/applications/misc/googleearth-pro/default.nix
index 5684d80f6e47..bc9995d00e5a 100644
--- a/pkgs/applications/misc/googleearth-pro/default.nix
+++ b/pkgs/applications/misc/googleearth-pro/default.nix
@@ -134,7 +134,6 @@ mkDerivation rec {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
-      shamilton
       xddxdd
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/applications/misc/ksmoothdock/default.nix b/pkgs/applications/misc/ksmoothdock/default.nix
index e5665632ed04..952458c8989d 100644
--- a/pkgs/applications/misc/ksmoothdock/default.nix
+++ b/pkgs/applications/misc/ksmoothdock/default.nix
@@ -42,7 +42,6 @@ mkDerivation rec {
     mainProgram = "ksmoothdock";
     license = lib.licenses.mit;
     homepage = "https://dangvd.github.io/ksmoothdock/";
-    maintainers = with lib.maintainers; [ shamilton ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/office/semantik/default.nix b/pkgs/applications/office/semantik/default.nix
index 5c805344b115..fcaa808c910c 100644
--- a/pkgs/applications/office/semantik/default.nix
+++ b/pkgs/applications/office/semantik/default.nix
@@ -94,7 +94,6 @@ mkDerivation rec {
     description = "Mind-mapping application for KDE";
     license = lib.licenses.mit;
     homepage = "https://waf.io/semantik.html";
-    maintainers = [ lib.maintainers.shamilton ];
     platforms = lib.platforms.linux;
     mainProgram = "semantik";
   };
diff --git a/pkgs/applications/radio/cqrlog/default.nix b/pkgs/applications/radio/cqrlog/default.nix
index ab0b5f9322d3..e17ee3fa221f 100644
--- a/pkgs/applications/radio/cqrlog/default.nix
+++ b/pkgs/applications/radio/cqrlog/default.nix
@@ -104,7 +104,6 @@ stdenv.mkDerivation rec {
     mainProgram = "cqrlog";
     homepage = "https://www.cqrlog.com/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ shamilton ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/bo/boca/package.nix b/pkgs/by-name/bo/boca/package.nix
index de108025a1f2..08312ed4fa50 100644
--- a/pkgs/by-name/bo/boca/package.nix
+++ b/pkgs/by-name/bo/boca/package.nix
@@ -46,7 +46,6 @@ stdenv.mkDerivation rec {
     description = "Component library used by the fre:ac audio converter";
     license = lib.licenses.gpl2Plus;
     homepage = "https://github.com/enzo1982/boca";
-    maintainers = with lib.maintainers; [ shamilton ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
index 701bf8943681..fb72353a7063 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/package.nix
+++ b/pkgs/by-name/bo/bottles-unwrapped/package.nix
@@ -131,7 +131,6 @@ python3Packages.buildPythonApplication rec {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       psydvl
-      shamilton
       Gliczy
       XBagon
     ];
diff --git a/pkgs/by-name/ci/cicero-tui/package.nix b/pkgs/by-name/ci/cicero-tui/package.nix
index a98b2312a315..ef1e18b1ea81 100644
--- a/pkgs/by-name/ci/cicero-tui/package.nix
+++ b/pkgs/by-name/ci/cicero-tui/package.nix
@@ -36,7 +36,6 @@ rustPlatform.buildRustPackage rec {
     description = "Unicode tool with a terminal user interface";
     homepage = "https://github.com/eyeplum/cicero-tui";
     license = with lib.licenses; [ gpl3Plus ];
-    maintainers = with lib.maintainers; [ shamilton ];
     platforms = lib.platforms.linux;
     mainProgram = "cicero";
   };
diff --git a/pkgs/by-name/ep/eplot/package.nix b/pkgs/by-name/ep/eplot/package.nix
index 0aec6e80dd06..a3c87de1f2fa 100644
--- a/pkgs/by-name/ep/eplot/package.nix
+++ b/pkgs/by-name/ep/eplot/package.nix
@@ -55,7 +55,6 @@ stdenv.mkDerivation {
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
       bjornfor
-      shamilton
     ];
   };
 }
diff --git a/pkgs/by-name/fo/fontfor/package.nix b/pkgs/by-name/fo/fontfor/package.nix
index f2efb58fa3f8..8ce1202b92b7 100644
--- a/pkgs/by-name/fo/fontfor/package.nix
+++ b/pkgs/by-name/fo/fontfor/package.nix
@@ -39,7 +39,6 @@ rustPlatform.buildRustPackage rec {
     description = "Find fonts which can show a specified character and preview them in browser";
     homepage = "https://github.com/7sDream/fontfor";
     license = with lib.licenses; [ gpl3Plus ];
-    maintainers = with lib.maintainers; [ shamilton ];
     platforms = lib.platforms.linux;
     mainProgram = "fontfor";
   };
diff --git a/pkgs/by-name/fr/freac/package.nix b/pkgs/by-name/fr/freac/package.nix
index ebbf7cbd2a29..5361edb24f94 100644
--- a/pkgs/by-name/fr/freac/package.nix
+++ b/pkgs/by-name/fr/freac/package.nix
@@ -35,7 +35,6 @@ stdenv.mkDerivation rec {
     description = "Audio converter and CD ripper with support for various popular formats and encoders";
     license = lib.licenses.gpl2Plus;
     homepage = "https://www.freac.org/";
-    maintainers = with lib.maintainers; [ shamilton ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/ha/hal-hardware-analyzer/package.nix b/pkgs/by-name/ha/hal-hardware-analyzer/package.nix
index 3b68619aac27..359f2e2d69c8 100644
--- a/pkgs/by-name/ha/hal-hardware-analyzer/package.nix
+++ b/pkgs/by-name/ha/hal-hardware-analyzer/package.nix
@@ -107,7 +107,6 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       ris
-      shamilton
     ];
   };
 }
diff --git a/pkgs/by-name/hs/hsetroot/package.nix b/pkgs/by-name/hs/hsetroot/package.nix
index fce226c0a2f5..d2ebbce41828 100644
--- a/pkgs/by-name/hs/hsetroot/package.nix
+++ b/pkgs/by-name/hs/hsetroot/package.nix
@@ -40,7 +40,6 @@ stdenv.mkDerivation rec {
     description = "Allows you to compose wallpapers ('root pixmaps') for X";
     homepage = "https://github.com/himdel/hsetroot";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ shamilton ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/in/inotify-tools/package.nix b/pkgs/by-name/in/inotify-tools/package.nix
index 6df57cf4265c..cde4f7bae819 100644
--- a/pkgs/by-name/in/inotify-tools/package.nix
+++ b/pkgs/by-name/in/inotify-tools/package.nix
@@ -34,7 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       marcweber
       pSub
-      shamilton
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/li/libudev-zero/package.nix b/pkgs/by-name/li/libudev-zero/package.nix
index 8d7630fe6bf2..b2a599de97e1 100644
--- a/pkgs/by-name/li/libudev-zero/package.nix
+++ b/pkgs/by-name/li/libudev-zero/package.nix
@@ -37,7 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/illiliti/libudev-zero/releases/tag/${finalAttrs.version}";
     maintainers = with lib.maintainers; [
       qyliss
-      shamilton
     ];
     license = lib.licenses.isc;
     pkgConfigModules = [ "libudev" ];
diff --git a/pkgs/by-name/lx/lxsession/package.nix b/pkgs/by-name/lx/lxsession/package.nix
index 2395e96c45db..fc73628cf152 100644
--- a/pkgs/by-name/lx/lxsession/package.nix
+++ b/pkgs/by-name/lx/lxsession/package.nix
@@ -61,7 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://wiki.lxde.org/en/LXSession";
     description = "Classic LXDE session manager";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.shamilton ];
     platforms = lib.platforms.linux;
     mainProgram = "lxsession";
   };
diff --git a/pkgs/by-name/me/melonDS/package.nix b/pkgs/by-name/me/melonDS/package.nix
index 3e6f41599aff..344f0a82db11 100644
--- a/pkgs/by-name/me/melonDS/package.nix
+++ b/pkgs/by-name/me/melonDS/package.nix
@@ -108,7 +108,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       artemist
       benley
-      shamilton
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
diff --git a/pkgs/by-name/mu/mutt-wizard/package.nix b/pkgs/by-name/mu/mutt-wizard/package.nix
index 01224aa23f76..e8b249856a96 100644
--- a/pkgs/by-name/mu/mutt-wizard/package.nix
+++ b/pkgs/by-name/mu/mutt-wizard/package.nix
@@ -21,7 +21,6 @@ stdenvNoCC.mkDerivation rec {
     description = "System for automatically configuring mutt and isync";
     homepage = "https://github.com/LukeSmithxyz/mutt-wizard";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ shamilton ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/my/mysqltuner/package.nix b/pkgs/by-name/my/mysqltuner/package.nix
index 495befde4995..0455ba4c650b 100644
--- a/pkgs/by-name/my/mysqltuner/package.nix
+++ b/pkgs/by-name/my/mysqltuner/package.nix
@@ -38,7 +38,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       peterhoeg
-      shamilton
     ];
     mainProgram = "mysqltuner";
   };
diff --git a/pkgs/by-name/nc/ncgopher/package.nix b/pkgs/by-name/nc/ncgopher/package.nix
index 42e6fe8a8341..841625e75073 100644
--- a/pkgs/by-name/nc/ncgopher/package.nix
+++ b/pkgs/by-name/nc/ncgopher/package.nix
@@ -37,7 +37,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Gopher and gemini client for the modern internet";
     homepage = "https://github.com/jansc/ncgopher";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ shamilton ];
     platforms = lib.platforms.linux;
     mainProgram = "ncgopher";
   };
diff --git a/pkgs/by-name/ni/nikto/package.nix b/pkgs/by-name/ni/nikto/package.nix
index fb5fb4ff09b3..4018e6f7f788 100644
--- a/pkgs/by-name/ni/nikto/package.nix
+++ b/pkgs/by-name/ni/nikto/package.nix
@@ -65,7 +65,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     homepage = "https://cirt.net/Nikto2";
     changelog = "https://github.com/sullo/nikto/releases/tag/${version}";
-    maintainers = with lib.maintainers; [ shamilton ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/nu/numworks-udev-rules/package.nix b/pkgs/by-name/nu/numworks-udev-rules/package.nix
index efa40f4bff5b..1903883ca604 100644
--- a/pkgs/by-name/nu/numworks-udev-rules/package.nix
+++ b/pkgs/by-name/nu/numworks-udev-rules/package.nix
@@ -25,7 +25,6 @@ stdenv.mkDerivation rec {
     description = "Udev rules for Numworks calculators";
     homepage = "https://numworks.com";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ shamilton ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/op/openvpn3/package.nix b/pkgs/by-name/op/openvpn3/package.nix
index c4223f7a93d3..c08b60451294 100644
--- a/pkgs/by-name/op/openvpn3/package.nix
+++ b/pkgs/by-name/op/openvpn3/package.nix
@@ -129,7 +129,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/OpenVPN/openvpn3-linux/";
     changelog = "https://github.com/OpenVPN/openvpn3-linux/releases/tag/v${version}";
     maintainers = with lib.maintainers; [
-      shamilton
       progrm_jarvis
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/pt/ptouch-print/package.nix b/pkgs/by-name/pt/ptouch-print/package.nix
index 00e999ca6a48..1434c666886b 100644
--- a/pkgs/by-name/pt/ptouch-print/package.nix
+++ b/pkgs/by-name/pt/ptouch-print/package.nix
@@ -52,7 +52,6 @@ stdenv.mkDerivation {
     homepage = "https://dominic.familie-radermacher.ch/projekte/ptouch-print/";
     license = lib.licenses.gpl3Plus;
     mainProgram = "ptouch-print";
-    maintainers = with lib.maintainers; [ shamilton ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/re/remake/package.nix b/pkgs/by-name/re/remake/package.nix
index baca92f494ff..0e7b2c31ec1a 100644
--- a/pkgs/by-name/re/remake/package.nix
+++ b/pkgs/by-name/re/remake/package.nix
@@ -38,7 +38,6 @@ stdenv.mkDerivation rec {
     platforms = with lib.platforms; linux ++ darwin;
     maintainers = with lib.maintainers; [
       bjornfor
-      shamilton
     ];
   };
 }
diff --git a/pkgs/by-name/sm/smooth/package.nix b/pkgs/by-name/sm/smooth/package.nix
index cc36156718f2..ef5ccaf4056b 100644
--- a/pkgs/by-name/sm/smooth/package.nix
+++ b/pkgs/by-name/sm/smooth/package.nix
@@ -56,7 +56,6 @@ stdenv.mkDerivation rec {
     mainProgram = "smooth-translator";
     license = lib.licenses.artistic2;
     homepage = "http://www.smooth-project.org/";
-    maintainers = with lib.maintainers; [ shamilton ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/sr/srt-live-server/package.nix b/pkgs/by-name/sr/srt-live-server/package.nix
index bd12eb63c5e1..f919cf72ad9c 100644
--- a/pkgs/by-name/sr/srt-live-server/package.nix
+++ b/pkgs/by-name/sr/srt-live-server/package.nix
@@ -38,7 +38,6 @@ stdenv.mkDerivation rec {
     description = "Open-source low latency livestreaming server, based on Secure Reliable Tranport (SRT)";
     license = lib.licenses.mit;
     homepage = "https://github.com/Edward-Wu/srt-live-server";
-    maintainers = with lib.maintainers; [ shamilton ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/us/usbview/package.nix b/pkgs/by-name/us/usbview/package.nix
index 6e9d69fe1238..d411eff7aff7 100644
--- a/pkgs/by-name/us/usbview/package.nix
+++ b/pkgs/by-name/us/usbview/package.nix
@@ -34,7 +34,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Only;
     homepage = "http://www.kroah.com/linux-usb/";
     maintainers = with lib.maintainers; [
-      shamilton
       h7x4
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/vk/vk-bootstrap/package.nix b/pkgs/by-name/vk/vk-bootstrap/package.nix
index f5d6a5c18581..b925d3f668ec 100644
--- a/pkgs/by-name/vk/vk-bootstrap/package.nix
+++ b/pkgs/by-name/vk/vk-bootstrap/package.nix
@@ -45,7 +45,6 @@ stdenv.mkDerivation rec {
     description = "Vulkan Bootstrapping Library";
     license = lib.licenses.mit;
     homepage = "https://github.com/charles-lunarg/vk-bootstrap";
-    maintainers = with lib.maintainers; [ shamilton ];
     platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/vo/vokoscreen-ng/package.nix b/pkgs/by-name/vo/vokoscreen-ng/package.nix
index 0e4c5258ca3d..cee6b3b06b43 100644
--- a/pkgs/by-name/vo/vokoscreen-ng/package.nix
+++ b/pkgs/by-name/vo/vokoscreen-ng/package.nix
@@ -68,7 +68,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     homepage = "https://github.com/vkohaupt/vokoscreenNG";
     maintainers = with lib.maintainers; [
-      shamilton
       dietmarw
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/wa/wasmer/package.nix b/pkgs/by-name/wa/wasmer/package.nix
index 0c7f6ba76d4b..9952a314f29c 100644
--- a/pkgs/by-name/wa/wasmer/package.nix
+++ b/pkgs/by-name/wa/wasmer/package.nix
@@ -68,7 +68,6 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.mit;
     platforms = with lib.platforms; linux ++ darwin;
     maintainers = with lib.maintainers; [
-      shamilton
       nickcao
     ];
   };
diff --git a/pkgs/by-name/wi/wiiuse/package.nix b/pkgs/by-name/wi/wiiuse/package.nix
index 51bdd333f750..e2f49ec4b6bf 100644
--- a/pkgs/by-name/wi/wiiuse/package.nix
+++ b/pkgs/by-name/wi/wiiuse/package.nix
@@ -51,7 +51,6 @@ stdenv.mkDerivation rec {
     mainProgram = "wiiuseexample";
     license = lib.licenses.gpl3Plus;
     homepage = "https://github.com/wiiuse/wiiuse";
-    maintainers = with lib.maintainers; [ shamilton ];
     platforms = with lib.platforms; unix;
   };
 }
diff --git a/pkgs/by-name/xe/xedit/package.nix b/pkgs/by-name/xe/xedit/package.nix
index 5da7c31da802..136882cd36c1 100644
--- a/pkgs/by-name/xe/xedit/package.nix
+++ b/pkgs/by-name/xe/xedit/package.nix
@@ -51,7 +51,6 @@ stdenv.mkDerivation rec {
     description = "Simple graphical text editor using Athena Widgets (Xaw)";
     homepage = "https://gitlab.freedesktop.org/xorg/app/xedit";
     license = with lib.licenses; [ mit ];
-    maintainers = with lib.maintainers; [ shamilton ];
     platforms = lib.platforms.unix;
     # never built on aarch64-darwin, x86_64-darwin since first introduction in nixpkgs
     broken = stdenv.hostPlatform.isDarwin;
diff --git a/pkgs/tools/misc/anystyle-cli/default.nix b/pkgs/tools/misc/anystyle-cli/default.nix
index 06f6ea893692..54c43750c479 100644
--- a/pkgs/tools/misc/anystyle-cli/default.nix
+++ b/pkgs/tools/misc/anystyle-cli/default.nix
@@ -40,7 +40,6 @@ buildRubyGem rec {
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [
       aschleck
-      shamilton
     ];
     mainProgram = "anystyle";
     platforms = lib.platforms.unix;
diff --git a/pkgs/tools/misc/haste-client/default.nix b/pkgs/tools/misc/haste-client/default.nix
index 0ff27c6a0fd7..9cd9e3c91980 100644
--- a/pkgs/tools/misc/haste-client/default.nix
+++ b/pkgs/tools/misc/haste-client/default.nix
@@ -12,7 +12,6 @@ bundlerApp {
     description = "Command line interface to the AnyStyle Parser and Finder";
     homepage = "https://rubygems.org/gems/haste";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ shamilton ];
     platforms = lib.platforms.unix;
     mainProgram = "haste";
   };
