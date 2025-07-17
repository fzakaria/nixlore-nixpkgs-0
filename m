From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop emaryn
Date: Thu, 17 Jul 2025 00:10:04 +0000
Message-ID: <425953.patch.a16bb485f58a@nixpkgs.nixlore.dev>
In-Reply-To: <425953@nixpkgs.nixlore.dev>
References: <425953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425953/commits/a16bb485f58aa54dca849bf9a316a3ce9386b670
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                              | 5 -----
 .../vscode/extensions/rooveterinaryinc.roo-cline/default.nix | 2 +-
 pkgs/by-name/al/alisthelper/package.nix                      | 2 +-
 pkgs/by-name/an/animeko/package.nix                          | 2 +-
 pkgs/by-name/au/aurea/package.nix                            | 2 +-
 pkgs/by-name/bl/bluebubbles/package.nix                      | 1 -
 pkgs/by-name/ca/casilda/package.nix                          | 2 +-
 pkgs/by-name/ch/chatmcp/package.nix                          | 2 +-
 pkgs/by-name/ch/chcase/package.nix                           | 2 +-
 pkgs/by-name/di/distroshelf/package.nix                      | 2 +-
 pkgs/by-name/fl/flclash/package.nix                          | 2 +-
 pkgs/by-name/fv/fvm/package.nix                              | 2 +-
 pkgs/by-name/gp/gpt-box/package.nix                          | 2 +-
 pkgs/by-name/ic/iconic/package.nix                           | 2 +-
 pkgs/by-name/kr/krillinai/package.nix                        | 2 +-
 pkgs/by-name/le/learn6502/package.nix                        | 2 +-
 pkgs/by-name/li/lifeograph/package.nix                       | 2 +-
 pkgs/by-name/mu/musicus/package.nix                          | 2 +-
 pkgs/by-name/ne/neohtop/package.nix                          | 2 +-
 pkgs/by-name/ne/newelle/package.nix                          | 2 +-
 pkgs/by-name/pa/pan/package.nix                              | 1 -
 pkgs/by-name/pr/proxypin/package.nix                         | 2 +-
 pkgs/by-name/qd/qdocumentview/package.nix                    | 2 +-
 pkgs/by-name/re/reflection-cpp/package.nix                   | 2 +-
 pkgs/by-name/re/reqable/package.nix                          | 2 +-
 pkgs/by-name/se/serigy/package.nix                           | 2 +-
 pkgs/by-name/se/server-box/package.nix                       | 2 +-
 pkgs/by-name/sp/sparkle/package.nix                          | 2 +-
 pkgs/by-name/st/stockpile/package.nix                        | 2 +-
 pkgs/by-name/ti/tiny-rdm/package.nix                         | 2 +-
 pkgs/by-name/vf/vfox/package.nix                             | 2 +-
 pkgs/by-name/wi/windsend/package.nix                         | 2 +-
 pkgs/by-name/wo/wox/package.nix                              | 2 +-
 pkgs/by-name/ya/yay/package.nix                              | 2 +-
 pkgs/by-name/za/zashboard/package.nix                        | 2 +-
 pkgs/development/python-modules/basswood-av/default.nix      | 2 +-
 pkgs/development/python-modules/bot-safe-agents/default.nix  | 2 +-
 pkgs/development/python-modules/dynaconf/default.nix         | 2 +-
 pkgs/development/python-modules/filesplit/default.nix        | 2 +-
 pkgs/development/python-modules/hatch-babel/default.nix      | 2 +-
 pkgs/development/python-modules/housekeeping/default.nix     | 2 +-
 pkgs/development/python-modules/kgb/default.nix              | 2 +-
 pkgs/development/python-modules/newspaper3k/default.nix      | 2 +-
 pkgs/development/python-modules/paddlex/default.nix          | 2 +-
 pkgs/development/python-modules/pip-install-test/default.nix | 2 +-
 pkgs/development/python-modules/pwdlib/default.nix           | 2 +-
 pkgs/development/python-modules/pydiffx/default.nix          | 2 +-
 .../python-modules/pyside6-fluent-widgets/default.nix        | 2 +-
 .../python-modules/pysidesix-frameless-window/default.nix    | 2 +-
 49 files changed, 46 insertions(+), 53 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 04a1e3c0b6d3..dc2ea742845e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7454,11 +7454,6 @@
     github = "EmanuelM153";
     githubId = 134736553;
   };
-  emaryn = {
-    name = "emaryn";
-    github = "emaryn";
-    githubId = 197520219;
-  };
   emattiza = {
     email = "nix@mattiza.dev";
     github = "emattiza";
diff --git a/pkgs/applications/editors/vscode/extensions/rooveterinaryinc.roo-cline/default.nix b/pkgs/applications/editors/vscode/extensions/rooveterinaryinc.roo-cline/default.nix
index c7eddaf465cb..59082fd2bbec 100644
--- a/pkgs/applications/editors/vscode/extensions/rooveterinaryinc.roo-cline/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/rooveterinaryinc.roo-cline/default.nix
@@ -19,6 +19,6 @@ vscode-utils.buildVscodeMarketplaceExtension {
     downloadPage = "https://marketplace.visualstudio.com/items?itemName=RooVeterinaryInc.roo-cline";
     homepage = "https://github.com/RooVetGit/Roo-Code";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/by-name/al/alisthelper/package.nix b/pkgs/by-name/al/alisthelper/package.nix
index 324f4fc9e477..ee30224960e7 100644
--- a/pkgs/by-name/al/alisthelper/package.nix
+++ b/pkgs/by-name/al/alisthelper/package.nix
@@ -71,7 +71,7 @@ flutter327.buildFlutterApplication {
     homepage = "https://github.com/Xmarmalade/alisthelper";
     mainProgram = "alisthelper";
     license = with lib.licenses; [ gpl3Plus ];
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
index df57d3a8209b..d411aa0d7986 100644
--- a/pkgs/by-name/an/animeko/package.nix
+++ b/pkgs/by-name/an/animeko/package.nix
@@ -249,7 +249,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/open-ani/animeko";
     mainProgram = "Ani";
     license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
     sourceProvenance = with lib.sourceTypes; [
       fromSource
       binaryBytecode
diff --git a/pkgs/by-name/au/aurea/package.nix b/pkgs/by-name/au/aurea/package.nix
index e901b4d1c466..8d3aba9f1902 100644
--- a/pkgs/by-name/au/aurea/package.nix
+++ b/pkgs/by-name/au/aurea/package.nix
@@ -64,6 +64,6 @@ python3Packages.buildPythonApplication rec {
     mainProgram = "aurea";
     platforms = lib.platforms.linux;
     license = with lib.licenses; [ gpl3Plus ];
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/by-name/bl/bluebubbles/package.nix b/pkgs/by-name/bl/bluebubbles/package.nix
index f2985d19add5..da4665d51bc8 100644
--- a/pkgs/by-name/bl/bluebubbles/package.nix
+++ b/pkgs/by-name/bl/bluebubbles/package.nix
@@ -65,7 +65,6 @@ flutter327.buildFlutterApplication rec {
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      emaryn
       zacharyweiss
     ];
   };
diff --git a/pkgs/by-name/ca/casilda/package.nix b/pkgs/by-name/ca/casilda/package.nix
index 9349c1a660b5..5662c5185262 100644
--- a/pkgs/by-name/ca/casilda/package.nix
+++ b/pkgs/by-name/ca/casilda/package.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://gitlab.gnome.org/jpu/casilda";
     description = "Simple Wayland compositor widget for Gtk 4 which can be used to embed other processes windows in Gtk 4 application";
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/ch/chatmcp/package.nix b/pkgs/by-name/ch/chatmcp/package.nix
index f7c8fff131b5..93e823beabf6 100644
--- a/pkgs/by-name/ch/chatmcp/package.nix
+++ b/pkgs/by-name/ch/chatmcp/package.nix
@@ -65,6 +65,6 @@ flutter332.buildFlutterApplication rec {
     mainProgram = "chatmcp";
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/by-name/ch/chcase/package.nix b/pkgs/by-name/ch/chcase/package.nix
index 6530a2b82035..b555d4f5907f 100644
--- a/pkgs/by-name/ch/chcase/package.nix
+++ b/pkgs/by-name/ch/chcase/package.nix
@@ -33,6 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Small library to convert case of a given string";
     license = lib.licenses.lgpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 })
diff --git a/pkgs/by-name/di/distroshelf/package.nix b/pkgs/by-name/di/distroshelf/package.nix
index 95febb64eadb..55996833ee50 100644
--- a/pkgs/by-name/di/distroshelf/package.nix
+++ b/pkgs/by-name/di/distroshelf/package.nix
@@ -55,6 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "distroshelf";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 })
diff --git a/pkgs/by-name/fl/flclash/package.nix b/pkgs/by-name/fl/flclash/package.nix
index 0e6d8ee33284..d1579fe227a4 100644
--- a/pkgs/by-name/fl/flclash/package.nix
+++ b/pkgs/by-name/fl/flclash/package.nix
@@ -32,7 +32,7 @@ let
     description = "Multi-platform proxy client based on ClashMeta, simple and easy to use, open-source and ad-free";
     homepage = "https://github.com/chen08209/FlClash";
     license = with lib.licenses; [ gpl3Plus ];
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 
   libclash = buildGoModule {
diff --git a/pkgs/by-name/fv/fvm/package.nix b/pkgs/by-name/fv/fvm/package.nix
index 5657c599d564..79b9adae63df 100644
--- a/pkgs/by-name/fv/fvm/package.nix
+++ b/pkgs/by-name/fv/fvm/package.nix
@@ -24,6 +24,6 @@ buildDartApplication rec {
     description = "Simple CLI to manage Flutter SDK versions";
     homepage = "https://github.com/leoafarias/fvm";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/by-name/gp/gpt-box/package.nix b/pkgs/by-name/gp/gpt-box/package.nix
index 05e7303298b4..cd4d8c871029 100644
--- a/pkgs/by-name/gp/gpt-box/package.nix
+++ b/pkgs/by-name/gp/gpt-box/package.nix
@@ -82,6 +82,6 @@ flutter329.buildFlutterApplication rec {
     mainProgram = "GPTBox";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/by-name/ic/iconic/package.nix b/pkgs/by-name/ic/iconic/package.nix
index 9a7ee856cce2..07cd692a27a0 100644
--- a/pkgs/by-name/ic/iconic/package.nix
+++ b/pkgs/by-name/ic/iconic/package.nix
@@ -70,6 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "folder_icon";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 })
diff --git a/pkgs/by-name/kr/krillinai/package.nix b/pkgs/by-name/kr/krillinai/package.nix
index 9718e3926900..271507158b53 100644
--- a/pkgs/by-name/kr/krillinai/package.nix
+++ b/pkgs/by-name/kr/krillinai/package.nix
@@ -50,6 +50,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/krillinai/KlicStudio/releases/tag/v${finalAttrs.version}";
     mainProgram = "krillinai-desktop";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 })
diff --git a/pkgs/by-name/le/learn6502/package.nix b/pkgs/by-name/le/learn6502/package.nix
index f11969aa70bb..b85c54e65ac1 100644
--- a/pkgs/by-name/le/learn6502/package.nix
+++ b/pkgs/by-name/le/learn6502/package.nix
@@ -78,6 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "eu.jumplink.Learn6502";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 })
diff --git a/pkgs/by-name/li/lifeograph/package.nix b/pkgs/by-name/li/lifeograph/package.nix
index 536b7a7bb3c8..7d99e2490c10 100644
--- a/pkgs/by-name/li/lifeograph/package.nix
+++ b/pkgs/by-name/li/lifeograph/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://lifeograph.sourceforge.net/doku.php?id=start";
     description = "Off-line and private journal and note taking application";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "lifeograph";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/mu/musicus/package.nix b/pkgs/by-name/mu/musicus/package.nix
index d67f47fcbdf2..171de94aa11f 100644
--- a/pkgs/by-name/mu/musicus/package.nix
+++ b/pkgs/by-name/mu/musicus/package.nix
@@ -68,6 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "musicus";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 })
diff --git a/pkgs/by-name/ne/neohtop/package.nix b/pkgs/by-name/ne/neohtop/package.nix
index 68de52fa7d01..1f92f6d06c6f 100644
--- a/pkgs/by-name/ne/neohtop/package.nix
+++ b/pkgs/by-name/ne/neohtop/package.nix
@@ -62,6 +62,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "NeoHtop";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 })
diff --git a/pkgs/by-name/ne/newelle/package.nix b/pkgs/by-name/ne/newelle/package.nix
index bbc81dc11798..75fd5230e469 100644
--- a/pkgs/by-name/ne/newelle/package.nix
+++ b/pkgs/by-name/ne/newelle/package.nix
@@ -99,6 +99,6 @@ python3Packages.buildPythonApplication rec {
     mainProgram = "newelle";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/by-name/pa/pan/package.nix b/pkgs/by-name/pa/pan/package.nix
index 93904d3712b5..4457e8b21fa2 100644
--- a/pkgs/by-name/pa/pan/package.nix
+++ b/pkgs/by-name/pa/pan/package.nix
@@ -75,7 +75,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://pan.rebelbase.com";
     maintainers = with lib.maintainers; [
       aleksana
-      emaryn
     ];
     platforms = lib.platforms.linux;
     license = with lib.licenses; [
diff --git a/pkgs/by-name/pr/proxypin/package.nix b/pkgs/by-name/pr/proxypin/package.nix
index 3318ff99ea94..6f36a8f01e98 100644
--- a/pkgs/by-name/pr/proxypin/package.nix
+++ b/pkgs/by-name/pr/proxypin/package.nix
@@ -46,6 +46,6 @@ flutter329.buildFlutterApplication rec {
     mainProgram = "ProxyPin";
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/by-name/qd/qdocumentview/package.nix b/pkgs/by-name/qd/qdocumentview/package.nix
index fc72f319be25..5a8348b42b8e 100644
--- a/pkgs/by-name/qd/qdocumentview/package.nix
+++ b/pkgs/by-name/qd/qdocumentview/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "qdocumentview";
     homepage = "https://gitlab.com/extraqt/qdocumentview";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/re/reflection-cpp/package.nix b/pkgs/by-name/re/reflection-cpp/package.nix
index 5030321129fb..76f90c3ab854 100644
--- a/pkgs/by-name/re/reflection-cpp/package.nix
+++ b/pkgs/by-name/re/reflection-cpp/package.nix
@@ -23,6 +23,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/contour-terminal/reflection-cpp";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 })
diff --git a/pkgs/by-name/re/reqable/package.nix b/pkgs/by-name/re/reqable/package.nix
index 8efa788b66fc..66415b4e162c 100644
--- a/pkgs/by-name/re/reqable/package.nix
+++ b/pkgs/by-name/re/reqable/package.nix
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "reqable";
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
     platforms = [ "x86_64-linux" ];
   };
 })
diff --git a/pkgs/by-name/se/serigy/package.nix b/pkgs/by-name/se/serigy/package.nix
index 75530d9159c4..6d30af93c8e3 100644
--- a/pkgs/by-name/se/serigy/package.nix
+++ b/pkgs/by-name/se/serigy/package.nix
@@ -60,6 +60,6 @@ python3Packages.buildPythonApplication rec {
     mainProgram = "serigy";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/by-name/se/server-box/package.nix b/pkgs/by-name/se/server-box/package.nix
index 10482a1db3ef..c7b0bb324a38 100644
--- a/pkgs/by-name/se/server-box/package.nix
+++ b/pkgs/by-name/se/server-box/package.nix
@@ -84,6 +84,6 @@ flutter332.buildFlutterApplication rec {
     mainProgram = "ServerBox";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/by-name/sp/sparkle/package.nix b/pkgs/by-name/sp/sparkle/package.nix
index 37caac36f600..ffca8e9a40d3 100644
--- a/pkgs/by-name/sp/sparkle/package.nix
+++ b/pkgs/by-name/sp/sparkle/package.nix
@@ -86,6 +86,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     license = lib.licenses.gpl3Plus;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 })
diff --git a/pkgs/by-name/st/stockpile/package.nix b/pkgs/by-name/st/stockpile/package.nix
index 9310ee53f519..905b0edf6b03 100644
--- a/pkgs/by-name/st/stockpile/package.nix
+++ b/pkgs/by-name/st/stockpile/package.nix
@@ -49,6 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "stockpile";
     license = lib.licenses.agpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 })
diff --git a/pkgs/by-name/ti/tiny-rdm/package.nix b/pkgs/by-name/ti/tiny-rdm/package.nix
index 661eb2246165..115e24975243 100644
--- a/pkgs/by-name/ti/tiny-rdm/package.nix
+++ b/pkgs/by-name/ti/tiny-rdm/package.nix
@@ -95,7 +95,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/tiny-craft/tiny-rdm";
     mainProgram = "tiny-rdm";
     license = with lib.licenses; [ gpl3Plus ];
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/vf/vfox/package.nix b/pkgs/by-name/vf/vfox/package.nix
index c968eb983df5..35db502a426a 100644
--- a/pkgs/by-name/vf/vfox/package.nix
+++ b/pkgs/by-name/vf/vfox/package.nix
@@ -46,6 +46,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/version-fox/vfox/releases/tag/v${finalAttrs.version}";
     mainProgram = "vfox";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 })
diff --git a/pkgs/by-name/wi/windsend/package.nix b/pkgs/by-name/wi/windsend/package.nix
index 35da5be07d58..b1405a986971 100644
--- a/pkgs/by-name/wi/windsend/package.nix
+++ b/pkgs/by-name/wi/windsend/package.nix
@@ -49,7 +49,7 @@ flutter329.buildFlutterApplication rec {
     homepage = "https://github.com/doraemonkeys/WindSend";
     mainProgram = "WindSend";
     license = with lib.licenses; [ mit ];
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/wo/wox/package.nix b/pkgs/by-name/wo/wox/package.nix
index f06e7652d6aa..45ca8af4d834 100644
--- a/pkgs/by-name/wo/wox/package.nix
+++ b/pkgs/by-name/wo/wox/package.nix
@@ -35,7 +35,7 @@ let
     description = "Cross-platform launcher that simply works";
     homepage = "https://github.com/Wox-launcher/Wox";
     license = with lib.licenses; [ gpl3Plus ];
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 
   ui-flutter = flutter332.buildFlutterApplication {
diff --git a/pkgs/by-name/ya/yay/package.nix b/pkgs/by-name/ya/yay/package.nix
index 10064e91ccf0..743e5027f20c 100644
--- a/pkgs/by-name/ya/yay/package.nix
+++ b/pkgs/by-name/ya/yay/package.nix
@@ -68,6 +68,6 @@ buildGoModule (finalAttrs: {
     mainProgram = "yay";
     platforms = lib.platforms.linux;
     license = with lib.licenses; [ gpl3Plus ];
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 })
diff --git a/pkgs/by-name/za/zashboard/package.nix b/pkgs/by-name/za/zashboard/package.nix
index 3b4b13a362fb..c150037ef591 100644
--- a/pkgs/by-name/za/zashboard/package.nix
+++ b/pkgs/by-name/za/zashboard/package.nix
@@ -53,6 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/Zephyruso/zashboard/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 })
diff --git a/pkgs/development/python-modules/basswood-av/default.nix b/pkgs/development/python-modules/basswood-av/default.nix
index 38b9997efb63..2d9f44b5b5be 100644
--- a/pkgs/development/python-modules/basswood-av/default.nix
+++ b/pkgs/development/python-modules/basswood-av/default.nix
@@ -35,6 +35,6 @@ buildPythonPackage rec {
     description = "Python bindings for ffmpeg libraries";
     homepage = "https://github.com/basswood-io/BasswoodAV";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/development/python-modules/bot-safe-agents/default.nix b/pkgs/development/python-modules/bot-safe-agents/default.nix
index db9e87a6fe3e..d50ebd986727 100644
--- a/pkgs/development/python-modules/bot-safe-agents/default.nix
+++ b/pkgs/development/python-modules/bot-safe-agents/default.nix
@@ -26,6 +26,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/ivan-sincek/bot-safe-agents";
     changelog = "https://github.com/ivan-sincek/bot-safe-agents/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/development/python-modules/dynaconf/default.nix b/pkgs/development/python-modules/dynaconf/default.nix
index c8540ba39bb0..8cf0598eda73 100644
--- a/pkgs/development/python-modules/dynaconf/default.nix
+++ b/pkgs/development/python-modules/dynaconf/default.nix
@@ -97,6 +97,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/dynaconf/dynaconf/blob/${src.tag}/CHANGELOG.md";
     mainProgram = "dynaconf";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/development/python-modules/filesplit/default.nix b/pkgs/development/python-modules/filesplit/default.nix
index 60d162d23f97..6c5f1bc14c93 100644
--- a/pkgs/development/python-modules/filesplit/default.nix
+++ b/pkgs/development/python-modules/filesplit/default.nix
@@ -25,6 +25,6 @@ buildPythonPackage rec {
     description = "Split file into multiple chunks based on the given size";
     homepage = "https://github.com/ram-jayapalan/filesplit";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/development/python-modules/hatch-babel/default.nix b/pkgs/development/python-modules/hatch-babel/default.nix
index c3e54cd69fc6..cbc1947b44ef 100644
--- a/pkgs/development/python-modules/hatch-babel/default.nix
+++ b/pkgs/development/python-modules/hatch-babel/default.nix
@@ -33,6 +33,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/NiklasRosenstein/hatch-babel";
     changelog = "https://github.com/NiklasRosenstein/hatch-babel/blob/${src.tag}/.changelog/${src.tag}.toml";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/development/python-modules/housekeeping/default.nix b/pkgs/development/python-modules/housekeeping/default.nix
index 5ecf01685479..51032fd41b89 100644
--- a/pkgs/development/python-modules/housekeeping/default.nix
+++ b/pkgs/development/python-modules/housekeeping/default.nix
@@ -31,6 +31,6 @@ buildPythonPackage rec {
     description = "Reusable deprecation helpers for Python projects";
     homepage = "https://github.com/beanbaginc/housekeeping";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/development/python-modules/kgb/default.nix b/pkgs/development/python-modules/kgb/default.nix
index 12a51c2c12f6..cc7c98fc6399 100644
--- a/pkgs/development/python-modules/kgb/default.nix
+++ b/pkgs/development/python-modules/kgb/default.nix
@@ -28,6 +28,6 @@ buildPythonPackage rec {
     description = "Python function spy support for unit tests";
     homepage = "https://github.com/beanbaginc/kgb";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/development/python-modules/newspaper3k/default.nix b/pkgs/development/python-modules/newspaper3k/default.nix
index bfb26ae40d9e..0131830209dd 100644
--- a/pkgs/development/python-modules/newspaper3k/default.nix
+++ b/pkgs/development/python-modules/newspaper3k/default.nix
@@ -39,6 +39,6 @@ buildPythonPackage rec {
     description = "Simplified python article discovery & extraction";
     homepage = "https://pypi.org/project/newspaper3k";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/development/python-modules/paddlex/default.nix b/pkgs/development/python-modules/paddlex/default.nix
index f0e3657e3353..c7c9b9fb356d 100644
--- a/pkgs/development/python-modules/paddlex/default.nix
+++ b/pkgs/development/python-modules/paddlex/default.nix
@@ -91,7 +91,7 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     description = "All-in-One Development Tool based on PaddlePaddle";
     changelog = "https://github.com/PaddlePaddle/PaddleX/releases/tag/${src.tag}";
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
diff --git a/pkgs/development/python-modules/pip-install-test/default.nix b/pkgs/development/python-modules/pip-install-test/default.nix
index 6bc939c82f3d..57636a7dbf9d 100644
--- a/pkgs/development/python-modules/pip-install-test/default.nix
+++ b/pkgs/development/python-modules/pip-install-test/default.nix
@@ -20,6 +20,6 @@ buildPythonPackage rec {
     description = "Minimal stub package to test success of pip install";
     homepage = "https://pypi.org/project/pip-install-test";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pwdlib/default.nix b/pkgs/development/python-modules/pwdlib/default.nix
index 53c1e226daeb..db85f55a3357 100644
--- a/pkgs/development/python-modules/pwdlib/default.nix
+++ b/pkgs/development/python-modules/pwdlib/default.nix
@@ -44,6 +44,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/frankie567/pwdlib/releases/tag/v${version}";
     homepage = "https://github.com/frankie567/pwdlib";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pydiffx/default.nix b/pkgs/development/python-modules/pydiffx/default.nix
index a9f48efd2dd2..9e98c6b17fc0 100644
--- a/pkgs/development/python-modules/pydiffx/default.nix
+++ b/pkgs/development/python-modules/pydiffx/default.nix
@@ -42,6 +42,6 @@ buildPythonPackage rec {
     description = "DiffX file format and utilities";
     homepage = "https://github.com/beanbaginc/diffx";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyside6-fluent-widgets/default.nix b/pkgs/development/python-modules/pyside6-fluent-widgets/default.nix
index bc1001a4c0cf..475646e64114 100644
--- a/pkgs/development/python-modules/pyside6-fluent-widgets/default.nix
+++ b/pkgs/development/python-modules/pyside6-fluent-widgets/default.nix
@@ -37,6 +37,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/zhiyiYo/PyQt-Fluent-Widgets";
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pysidesix-frameless-window/default.nix b/pkgs/development/python-modules/pysidesix-frameless-window/default.nix
index a0fa029b0816..4180793dee5d 100644
--- a/pkgs/development/python-modules/pysidesix-frameless-window/default.nix
+++ b/pkgs/development/python-modules/pysidesix-frameless-window/default.nix
@@ -31,6 +31,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/zhiyiYo/PyQt-Frameless-Window";
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ emaryn ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
