From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove matteopacini
Date: Sun, 08 Nov 2026 22:05:55 +0000
Message-ID: <585140.patch.e01f1c11a7d8@nixpkgs.nixlore.dev>
In-Reply-To: <585140@nixpkgs.nixlore.dev>
References: <585140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585140/commits/e01f1c11a7d8c0664b1f4f7895ebc733db95bb6c
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix                             | 6 ------
 nixos/tests/nzbhydra2.nix                                   | 2 +-
 nixos/tests/seerr.nix                                       | 1 -
 .../vscode/extensions/augment.vscode-augment/default.nix    | 2 +-
 .../vscode/extensions/saoudrizwan.claude-dev/default.nix    | 2 +-
 pkgs/by-name/_2/_2ship2harkinian/package.nix                | 1 -
 pkgs/by-name/_8/_86box/package.nix                          | 1 -
 pkgs/by-name/au/augustus/package.nix                        | 1 -
 pkgs/by-name/co/corsix-th/package.nix                       | 1 -
 pkgs/by-name/de/dedup-darwin/package.nix                    | 2 +-
 pkgs/by-name/dv/dvdisaster/package.nix                      | 2 +-
 pkgs/by-name/ea/easyaudiosync/package.nix                   | 2 +-
 pkgs/by-name/ea/easytag/package.nix                         | 2 +-
 pkgs/by-name/gd/gdevelop/package.nix                        | 1 -
 pkgs/by-name/ju/julius/package.nix                          | 1 -
 pkgs/by-name/ke/kew/package.nix                             | 1 -
 pkgs/by-name/ke/keycastr/package.nix                        | 2 +-
 pkgs/by-name/lo/loopwm/package.nix                          | 2 +-
 pkgs/by-name/ne/needle/package.nix                          | 2 +-
 pkgs/by-name/nz/nzbhydra2/package.nix                       | 1 -
 pkgs/by-name/op/opencommit/package.nix                      | 2 +-
 pkgs/by-name/op/opensupaplex/package.nix                    | 2 +-
 pkgs/by-name/pc/pcsx2/package.nix                           | 1 -
 pkgs/by-name/pr/protoc-gen-swift/package.nix                | 2 +-
 pkgs/by-name/pr/protonmail-desktop/package.nix              | 1 -
 pkgs/by-name/pr/proxyman/package.nix                        | 1 -
 pkgs/by-name/re/realm-studio/package.nix                    | 2 +-
 pkgs/by-name/sh/shipwright/package.nix                      | 2 +-
 pkgs/by-name/sp/spotify/darwin.nix                          | 1 -
 pkgs/by-name/sw/swiftbar/package.nix                        | 2 +-
 pkgs/by-name/sw/swiftlint/package.nix                       | 1 -
 pkgs/by-name/sy/sysmenu/package.nix                         | 2 +-
 pkgs/by-name/up/upscayl/package.nix                         | 1 -
 pkgs/by-name/vi/video2x/package.nix                         | 2 +-
 pkgs/by-name/xc/xcodes/package.nix                          | 1 -
 pkgs/by-name/xe/xemu/package.nix                            | 1 -
 .../custom-components/octopus_energy/package.nix            | 2 +-
 .../home-assistant/custom-components/volvo_cars/package.nix | 1 -
 38 files changed, 19 insertions(+), 43 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4ab9aecc8024..8391be51965e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18466,12 +18466,6 @@
     githubId = 155063357;
     name = "Matteo Bongiovanni";
   };
-  matteopacini = {
-    email = "m@matteopacini.me";
-    github = "matteo-pacini";
-    githubId = 3139724;
-    name = "Matteo Pacini";
-  };
   mattfield = {
     email = "matt@mild.systems";
     github = "mattfield";
diff --git a/nixos/tests/nzbhydra2.nix b/nixos/tests/nzbhydra2.nix
index 366fed4992e9..4d4d8bcccfe5 100644
--- a/nixos/tests/nzbhydra2.nix
+++ b/nixos/tests/nzbhydra2.nix
@@ -1,7 +1,7 @@
 { lib, ... }:
 {
   name = "nzbhydra2";
-  meta.maintainers = with lib.maintainers; [ matteopacini ];
+  meta.maintainers = [ ];
 
   nodes.machine =
     { pkgs, ... }:
diff --git a/nixos/tests/seerr.nix b/nixos/tests/seerr.nix
index 9fb951489e2d..fc8d8dbfd7da 100644
--- a/nixos/tests/seerr.nix
+++ b/nixos/tests/seerr.nix
@@ -2,7 +2,6 @@
 {
   name = "seerr";
   meta.maintainers = with lib.maintainers; [
-    matteopacini
     fallenbagel
   ];
 
diff --git a/pkgs/applications/editors/vscode/extensions/augment.vscode-augment/default.nix b/pkgs/applications/editors/vscode/extensions/augment.vscode-augment/default.nix
index 85ea94bf4822..154c729baed4 100644
--- a/pkgs/applications/editors/vscode/extensions/augment.vscode-augment/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/augment.vscode-augment/default.nix
@@ -18,6 +18,6 @@ vscode-utils.buildVscodeMarketplaceExtension {
     homepage = "https://augmentcode.com/";
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    maintainers = [ lib.maintainers.matteopacini ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/applications/editors/vscode/extensions/saoudrizwan.claude-dev/default.nix b/pkgs/applications/editors/vscode/extensions/saoudrizwan.claude-dev/default.nix
index d4cc56f4c3c9..fd1275e5a496 100644
--- a/pkgs/applications/editors/vscode/extensions/saoudrizwan.claude-dev/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/saoudrizwan.claude-dev/default.nix
@@ -16,6 +16,6 @@ vscode-utils.buildVscodeMarketplaceExtension {
     downloadPage = "https://github.com/cline/cline";
     homepage = "https://github.com/cline/cline";
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.matteopacini ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/_2/_2ship2harkinian/package.nix b/pkgs/by-name/_2/_2ship2harkinian/package.nix
index 2668e8fc1247..aba4d75269e4 100644
--- a/pkgs/by-name/_2/_2ship2harkinian/package.nix
+++ b/pkgs/by-name/_2/_2ship2harkinian/package.nix
@@ -304,7 +304,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [
       qubitnano
-      matteopacini
     ];
     license = with lib.licenses; [
       # OTRExporter, ZAPDTR, libultraship, libgfxd, thread_pool
diff --git a/pkgs/by-name/_8/_86box/package.nix b/pkgs/by-name/_8/_86box/package.nix
index 9c2af3bc015f..cddeebb37416 100644
--- a/pkgs/by-name/_8/_86box/package.nix
+++ b/pkgs/by-name/_8/_86box/package.nix
@@ -152,7 +152,6 @@ stdenv.mkDerivation (finalAttrs: {
       [ gpl2Only ] ++ lib.optional (unfreeEnableDiscord || unfreeEnableRoms) unfree;
     maintainers = with lib.maintainers; [
       jchw
-      matteopacini
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
diff --git a/pkgs/by-name/au/augustus/package.nix b/pkgs/by-name/au/augustus/package.nix
index f6be90fd9773..74cb050810e5 100644
--- a/pkgs/by-name/au/augustus/package.nix
+++ b/pkgs/by-name/au/augustus/package.nix
@@ -54,7 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       Thra11
-      matteopacini
     ];
   };
 })
diff --git a/pkgs/by-name/co/corsix-th/package.nix b/pkgs/by-name/co/corsix-th/package.nix
index c8753306e57d..6630a7482457 100644
--- a/pkgs/by-name/co/corsix-th/package.nix
+++ b/pkgs/by-name/co/corsix-th/package.nix
@@ -94,7 +94,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       hughobrien
-      matteopacini
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
diff --git a/pkgs/by-name/de/dedup-darwin/package.nix b/pkgs/by-name/de/dedup-darwin/package.nix
index 9f177323afb5..4048cb6d8309 100644
--- a/pkgs/by-name/de/dedup-darwin/package.nix
+++ b/pkgs/by-name/de/dedup-darwin/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Darwin utility to replace duplicate file data with a copy-on-write clone";
     homepage = "https://github.com/ttkb-oss/dedup";
     license = lib.licenses.bsd2;
-    maintainers = [ lib.maintainers.matteopacini ];
+    maintainers = [ ];
     platforms = lib.platforms.darwin;
     mainProgram = "dedup";
   };
diff --git a/pkgs/by-name/dv/dvdisaster/package.nix b/pkgs/by-name/dv/dvdisaster/package.nix
index ce7cc41236e9..88f181228e55 100644
--- a/pkgs/by-name/dv/dvdisaster/package.nix
+++ b/pkgs/by-name/dv/dvdisaster/package.nix
@@ -110,7 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.matteopacini ];
+    maintainers = [ ];
     mainProgram = "dvdisaster";
     # Tests are not parallelized, and take a long time to run (1-3 hours, depending on CPU)
     # Max observed time: ~4 hours on a "big-parallel" builder
diff --git a/pkgs/by-name/ea/easyaudiosync/package.nix b/pkgs/by-name/ea/easyaudiosync/package.nix
index 27eccb8f6ae9..266316043013 100644
--- a/pkgs/by-name/ea/easyaudiosync/package.nix
+++ b/pkgs/by-name/ea/easyaudiosync/package.nix
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/complexlogic/EasyAudioSync";
     license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [ matteopacini ];
+    maintainers = [ ];
     platforms = with lib.platforms; linux ++ darwin;
   };
 })
diff --git a/pkgs/by-name/ea/easytag/package.nix b/pkgs/by-name/ea/easytag/package.nix
index a4a9f7df38b5..c57c71527290 100644
--- a/pkgs/by-name/ea/easytag/package.nix
+++ b/pkgs/by-name/ea/easytag/package.nix
@@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
     mainProgram = "easytag";
     homepage = "https://gitlab.gnome.org/GNOME/easytag";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ matteopacini ];
+    maintainers = [ ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
diff --git a/pkgs/by-name/gd/gdevelop/package.nix b/pkgs/by-name/gd/gdevelop/package.nix
index 74b569abe83a..733aff63a95b 100644
--- a/pkgs/by-name/gd/gdevelop/package.nix
+++ b/pkgs/by-name/gd/gdevelop/package.nix
@@ -14,7 +14,6 @@ let
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [
       tombert
-      matteopacini
     ];
     mainProgram = "gdevelop";
     platforms = [ "x86_64-linux" ] ++ lib.platforms.darwin;
diff --git a/pkgs/by-name/ju/julius/package.nix b/pkgs/by-name/ju/julius/package.nix
index ba4c45d64f8a..77f8f32e8394 100644
--- a/pkgs/by-name/ju/julius/package.nix
+++ b/pkgs/by-name/ju/julius/package.nix
@@ -58,7 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       Thra11
-      matteopacini
     ];
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/ke/kew/package.nix b/pkgs/by-name/ke/kew/package.nix
index b4fd92f41dcd..79cfe1f63c51 100644
--- a/pkgs/by-name/ke/kew/package.nix
+++ b/pkgs/by-name/ke/kew/package.nix
@@ -106,7 +106,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       demine
       ddogfoodd
-      matteopacini
     ];
     mainProgram = "kew";
   };
diff --git a/pkgs/by-name/ke/keycastr/package.nix b/pkgs/by-name/ke/keycastr/package.nix
index 6763809f126f..6c2033ba3e81 100644
--- a/pkgs/by-name/ke/keycastr/package.nix
+++ b/pkgs/by-name/ke/keycastr/package.nix
@@ -31,7 +31,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Open-source keystroke visualizer";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ matteopacini ];
+    maintainers = [ ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 })
diff --git a/pkgs/by-name/lo/loopwm/package.nix b/pkgs/by-name/lo/loopwm/package.nix
index de60e517b780..84cefbb69079 100644
--- a/pkgs/by-name/lo/loopwm/package.nix
+++ b/pkgs/by-name/lo/loopwm/package.nix
@@ -43,7 +43,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "macOS Window management made elegant";
     homepage = "https://github.com/MrKai77/Loop";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ matteopacini ];
+    maintainers = [ ];
     mainProgram = "loopwm";
     platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
diff --git a/pkgs/by-name/ne/needle/package.nix b/pkgs/by-name/ne/needle/package.nix
index b8297255e4b6..247b752d2d9d 100644
--- a/pkgs/by-name/ne/needle/package.nix
+++ b/pkgs/by-name/ne/needle/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/uber/needle";
     license = lib.licenses.asl20;
     mainProgram = "needle";
-    maintainers = with lib.maintainers; [ matteopacini ];
+    maintainers = [ ];
     platforms = lib.platforms.darwin;
   };
 }
diff --git a/pkgs/by-name/nz/nzbhydra2/package.nix b/pkgs/by-name/nz/nzbhydra2/package.nix
index d8de4d5238af..3cf3990db40d 100644
--- a/pkgs/by-name/nz/nzbhydra2/package.nix
+++ b/pkgs/by-name/nz/nzbhydra2/package.nix
@@ -134,7 +134,6 @@ maven.buildMavenPackage {
     changelog = "https://github.com/theotherp/nzbhydra2/releases/tag/v${version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
-      matteopacini
       tmarkus
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/op/opencommit/package.nix b/pkgs/by-name/op/opencommit/package.nix
index 00d47b89a529..4d1b77a4b020 100644
--- a/pkgs/by-name/op/opencommit/package.nix
+++ b/pkgs/by-name/op/opencommit/package.nix
@@ -30,7 +30,7 @@ buildNpmPackage rec {
     description = "AI-powered commit message generator";
     homepage = "https://www.npmjs.com/package/opencommit";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.matteopacini ];
+    maintainers = [ ];
     mainProgram = "oco";
   };
 
diff --git a/pkgs/by-name/op/opensupaplex/package.nix b/pkgs/by-name/op/opensupaplex/package.nix
index cb95343bec73..37c6e7c59053 100644
--- a/pkgs/by-name/op/opensupaplex/package.nix
+++ b/pkgs/by-name/op/opensupaplex/package.nix
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/sergiou87/open-supaplex";
     changelog = "https://github.com/sergiou87/open-supaplex/blob/master/changelog/v${finalAttrs.version}.txt";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ matteopacini ];
+    maintainers = [ ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "opensupaplex";
   };
diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
index 6d5a9a8dfb9c..619d69e2ac15 100644
--- a/pkgs/by-name/pc/pcsx2/package.nix
+++ b/pkgs/by-name/pc/pcsx2/package.nix
@@ -167,7 +167,6 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       _0david0mp
       govanify
-      matteopacini
     ];
     platforms = lib.systems.inspect.patternLogicalAnd lib.systems.inspect.patterns.isLinux lib.systems.inspect.patterns.isx86_64;
   };
diff --git a/pkgs/by-name/pr/protoc-gen-swift/package.nix b/pkgs/by-name/pr/protoc-gen-swift/package.nix
index 8490731a190d..11af16058a72 100644
--- a/pkgs/by-name/pr/protoc-gen-swift/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-swift/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Protobuf plugin for generating Swift code";
     homepage = "https://github.com/apple/swift-protobuf";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ matteopacini ];
+    maintainers = [ ];
     mainProgram = "protoc-gen-swift";
     inherit (swift.meta) platforms badPlatforms;
   };
diff --git a/pkgs/by-name/pr/protonmail-desktop/package.nix b/pkgs/by-name/pr/protonmail-desktop/package.nix
index 6b1bfe239da4..e4d07fd5f9e2 100644
--- a/pkgs/by-name/pr/protonmail-desktop/package.nix
+++ b/pkgs/by-name/pr/protonmail-desktop/package.nix
@@ -87,7 +87,6 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       rsniezek
-      matteopacini
     ];
     platforms = [
       "x86_64-linux"
diff --git a/pkgs/by-name/pr/proxyman/package.nix b/pkgs/by-name/pr/proxyman/package.nix
index 5e68fd64ca25..64f9174d70ab 100644
--- a/pkgs/by-name/pr/proxyman/package.nix
+++ b/pkgs/by-name/pr/proxyman/package.nix
@@ -57,7 +57,6 @@ let
     mainProgram = "proxyman";
     maintainers = with lib.maintainers; [
       nilathedragon
-      matteopacini
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
diff --git a/pkgs/by-name/re/realm-studio/package.nix b/pkgs/by-name/re/realm-studio/package.nix
index 8867fd8e200d..7b78f071b36e 100644
--- a/pkgs/by-name/re/realm-studio/package.nix
+++ b/pkgs/by-name/re/realm-studio/package.nix
@@ -29,7 +29,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Visual tool to view, edit, and model Realm databases";
     homepage = "https://www.mongodb.com/docs/atlas/device-sdks/studio/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ matteopacini ];
+    maintainers = [ ];
     platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
diff --git a/pkgs/by-name/sh/shipwright/package.nix b/pkgs/by-name/sh/shipwright/package.nix
index f88af6cf3e42..416b2e3a05c6 100644
--- a/pkgs/by-name/sh/shipwright/package.nix
+++ b/pkgs/by-name/sh/shipwright/package.nix
@@ -294,7 +294,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "PC port of Ocarina of Time with modern controls, widescreen, high-resolution, and more";
     mainProgram = "soh";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ matteopacini ];
+    maintainers = [ ];
     license = with lib.licenses; [
       # libultraship, Torch
       mit
diff --git a/pkgs/by-name/sp/spotify/darwin.nix b/pkgs/by-name/sp/spotify/darwin.nix
index 232908720a79..cd5ce82dd606 100644
--- a/pkgs/by-name/sp/spotify/darwin.nix
+++ b/pkgs/by-name/sp/spotify/darwin.nix
@@ -38,7 +38,6 @@ stdenv.mkDerivation {
 
   meta = meta // {
     maintainers = with lib.maintainers; [
-      matteopacini
       Enzime
     ];
   };
diff --git a/pkgs/by-name/sw/swiftbar/package.nix b/pkgs/by-name/sw/swiftbar/package.nix
index d110a3c3a0ef..a65bc95344c5 100644
--- a/pkgs/by-name/sw/swiftbar/package.nix
+++ b/pkgs/by-name/sw/swiftbar/package.nix
@@ -42,6 +42,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [ matteopacini ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/sw/swiftlint/package.nix b/pkgs/by-name/sw/swiftlint/package.nix
index 2fa751c74cff..98fe4b18ed6c 100644
--- a/pkgs/by-name/sw/swiftlint/package.nix
+++ b/pkgs/by-name/sw/swiftlint/package.nix
@@ -79,7 +79,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "swiftlint";
     maintainers = with lib.maintainers; [
-      matteopacini
       DimitarNestorov
     ];
     platforms = lib.attrNames sources.platforms;
diff --git a/pkgs/by-name/sy/sysmenu/package.nix b/pkgs/by-name/sy/sysmenu/package.nix
index 27525dcc7122..6fae41ea6b22 100644
--- a/pkgs/by-name/sy/sysmenu/package.nix
+++ b/pkgs/by-name/sy/sysmenu/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation {
     homepage = "https://github.com/System64fumo/sysmenu";
     license = lib.licenses.wtfpl;
     mainProgram = "sysmenu";
-    maintainers = with lib.maintainers; [ matteopacini ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/up/upscayl/package.nix b/pkgs/by-name/up/upscayl/package.nix
index 6874e50bb4d2..a46655cd6b06 100644
--- a/pkgs/by-name/up/upscayl/package.nix
+++ b/pkgs/by-name/up/upscayl/package.nix
@@ -23,7 +23,6 @@ let
     homepage = "https://upscayl.github.io/";
     maintainers = with lib.maintainers; [
       icy-thought
-      matteopacini
     ];
     license = lib.licenses.agpl3Plus;
     platforms = [ "x86_64-linux" ] ++ lib.platforms.darwin;
diff --git a/pkgs/by-name/vi/video2x/package.nix b/pkgs/by-name/vi/video2x/package.nix
index 15553dde300c..61134fb94380 100644
--- a/pkgs/by-name/vi/video2x/package.nix
+++ b/pkgs/by-name/vi/video2x/package.nix
@@ -87,6 +87,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.agpl3Plus;
     platforms = [ "x86_64-linux" ];
     mainProgram = "video2x";
-    maintainers = [ lib.maintainers.matteopacini ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/xc/xcodes/package.nix b/pkgs/by-name/xc/xcodes/package.nix
index 2346faaddbc1..782227cccc92 100644
--- a/pkgs/by-name/xc/xcodes/package.nix
+++ b/pkgs/by-name/xc/xcodes/package.nix
@@ -53,7 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       _0x120581f
       emilytrau
-      matteopacini
     ];
     platforms = lib.platforms.darwin;
   };
diff --git a/pkgs/by-name/xe/xemu/package.nix b/pkgs/by-name/xe/xemu/package.nix
index d6b735c934a7..f96b323a728d 100644
--- a/pkgs/by-name/xe/xemu/package.nix
+++ b/pkgs/by-name/xe/xemu/package.nix
@@ -183,7 +183,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "xemu";
     maintainers = with lib.maintainers; [
       marcin-serwin
-      matteopacini
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
diff --git a/pkgs/servers/home-assistant/custom-components/octopus_energy/package.nix b/pkgs/servers/home-assistant/custom-components/octopus_energy/package.nix
index eb58d28c4b3c..0cb97baa6650 100644
--- a/pkgs/servers/home-assistant/custom-components/octopus_energy/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/octopus_energy/package.nix
@@ -56,7 +56,7 @@ buildHomeAssistantComponent rec {
     changelog = "https://github.com/BottlecapDave/HomeAssistant-OctopusEnergy/releases/tag/v${version}";
     description = "Unofficial Home Assistant integration for interacting with Octopus Energy";
     homepage = "https://github.com/BottlecapDave/HomeAssistant-OctopusEnergy";
-    maintainers = [ lib.maintainers.matteopacini ];
+    maintainers = [ ];
     license = lib.licenses.mit;
   };
 
diff --git a/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix b/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix
index 24cca802d35b..42946331b8dd 100644
--- a/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix
@@ -21,7 +21,6 @@ buildHomeAssistantComponent rec {
     homepage = "https://github.com/thomasddn/ha-volvo-cars";
     description = "Volvo Cars Home Assistant integration";
     maintainers = with lib.maintainers; [
-      matteopacini
       seberm
     ];
     license = lib.licenses.gpl3Only;
