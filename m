From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: re-add matteopacini
Date: Sun, 06 Dec 2026 10:03:44 +0000
Message-ID: <598269.patch.57f7d1161228@nixpkgs.nixlore.dev>
In-Reply-To: <598269@nixpkgs.nixlore.dev>
References: <598269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598269/commits/57f7d11612281b69a520c81df4f897af43d9b90c
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 094f53c6d42d27e5819628bda6ab37469f28ad0e (#585140).
opensupaplex and shipwright gain me as a co-maintainer next to their
new maintainers; claude-dev and opencommit stay as they are.

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix                             | 6 ++++++
 nixos/tests/nzbhydra2.nix                                   | 2 +-
 nixos/tests/seerr.nix                                       | 1 +
 .../vscode/extensions/augment.vscode-augment/default.nix    | 2 +-
 pkgs/by-name/_2/_2ship2harkinian/package.nix                | 1 +
 pkgs/by-name/_8/_86box/package.nix                          | 1 +
 pkgs/by-name/au/augustus/package.nix                        | 1 +
 pkgs/by-name/co/corsix-th/package.nix                       | 1 +
 pkgs/by-name/de/dedup-darwin/package.nix                    | 2 +-
 pkgs/by-name/dv/dvdisaster/package.nix                      | 2 +-
 pkgs/by-name/ea/easyaudiosync/package.nix                   | 2 +-
 pkgs/by-name/ea/easytag/package.nix                         | 2 +-
 pkgs/by-name/gd/gdevelop/package.nix                        | 1 +
 pkgs/by-name/ju/julius/package.nix                          | 1 +
 pkgs/by-name/ke/kew/package.nix                             | 1 +
 pkgs/by-name/ke/keycastr/package.nix                        | 2 +-
 pkgs/by-name/lo/loopwm/package.nix                          | 2 +-
 pkgs/by-name/ne/needle/package.nix                          | 2 +-
 pkgs/by-name/nz/nzbhydra2/package.nix                       | 1 +
 pkgs/by-name/op/opensupaplex/package.nix                    | 5 ++++-
 pkgs/by-name/pc/pcsx2/package.nix                           | 1 +
 pkgs/by-name/pr/protoc-gen-swift/package.nix                | 2 +-
 pkgs/by-name/pr/protonmail-desktop/package.nix              | 1 +
 pkgs/by-name/pr/proxyman/package.nix                        | 1 +
 pkgs/by-name/re/realm-studio/package.nix                    | 2 +-
 pkgs/by-name/sh/shipwright/package.nix                      | 5 ++++-
 pkgs/by-name/sp/spotify/darwin.nix                          | 1 +
 pkgs/by-name/sw/swiftbar/package.nix                        | 2 +-
 pkgs/by-name/sw/swiftlint/package.nix                       | 1 +
 pkgs/by-name/sy/sysmenu/package.nix                         | 2 +-
 pkgs/by-name/up/upscayl/package.nix                         | 1 +
 pkgs/by-name/vi/video2x/package.nix                         | 2 +-
 pkgs/by-name/xc/xcodes/package.nix                          | 1 +
 pkgs/by-name/xe/xemu/package.nix                            | 1 +
 .../custom-components/octopus_energy/package.nix            | 2 +-
 .../home-assistant/custom-components/volvo_cars/package.nix | 1 +
 36 files changed, 47 insertions(+), 17 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9d26a12ce0fd..1673c5519edd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18785,6 +18785,12 @@
     githubId = 155063357;
     name = "Matteo Bongiovanni";
   };
+  matteopacini = {
+    email = "m@matteopacini.me";
+    github = "matteo-pacini";
+    githubId = 3139724;
+    name = "Matteo Pacini";
+  };
   mattfield = {
     email = "matt@mild.systems";
     github = "mattfield";
diff --git a/nixos/tests/nzbhydra2.nix b/nixos/tests/nzbhydra2.nix
index 4d4d8bcccfe5..366fed4992e9 100644
--- a/nixos/tests/nzbhydra2.nix
+++ b/nixos/tests/nzbhydra2.nix
@@ -1,7 +1,7 @@
 { lib, ... }:
 {
   name = "nzbhydra2";
-  meta.maintainers = [ ];
+  meta.maintainers = with lib.maintainers; [ matteopacini ];
 
   nodes.machine =
     { pkgs, ... }:
diff --git a/nixos/tests/seerr.nix b/nixos/tests/seerr.nix
index fc8d8dbfd7da..9fb951489e2d 100644
--- a/nixos/tests/seerr.nix
+++ b/nixos/tests/seerr.nix
@@ -2,6 +2,7 @@
 {
   name = "seerr";
   meta.maintainers = with lib.maintainers; [
+    matteopacini
     fallenbagel
   ];
 
diff --git a/pkgs/applications/editors/vscode/extensions/augment.vscode-augment/default.nix b/pkgs/applications/editors/vscode/extensions/augment.vscode-augment/default.nix
index 154c729baed4..85ea94bf4822 100644
--- a/pkgs/applications/editors/vscode/extensions/augment.vscode-augment/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/augment.vscode-augment/default.nix
@@ -18,6 +18,6 @@ vscode-utils.buildVscodeMarketplaceExtension {
     homepage = "https://augmentcode.com/";
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.matteopacini ];
   };
 }
diff --git a/pkgs/by-name/_2/_2ship2harkinian/package.nix b/pkgs/by-name/_2/_2ship2harkinian/package.nix
index aba4d75269e4..2668e8fc1247 100644
--- a/pkgs/by-name/_2/_2ship2harkinian/package.nix
+++ b/pkgs/by-name/_2/_2ship2harkinian/package.nix
@@ -304,6 +304,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [
       qubitnano
+      matteopacini
     ];
     license = with lib.licenses; [
       # OTRExporter, ZAPDTR, libultraship, libgfxd, thread_pool
diff --git a/pkgs/by-name/_8/_86box/package.nix b/pkgs/by-name/_8/_86box/package.nix
index cddeebb37416..9c2af3bc015f 100644
--- a/pkgs/by-name/_8/_86box/package.nix
+++ b/pkgs/by-name/_8/_86box/package.nix
@@ -152,6 +152,7 @@ stdenv.mkDerivation (finalAttrs: {
       [ gpl2Only ] ++ lib.optional (unfreeEnableDiscord || unfreeEnableRoms) unfree;
     maintainers = with lib.maintainers; [
       jchw
+      matteopacini
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
diff --git a/pkgs/by-name/au/augustus/package.nix b/pkgs/by-name/au/augustus/package.nix
index 6d3bc2bfd0b0..4afb38c4697a 100644
--- a/pkgs/by-name/au/augustus/package.nix
+++ b/pkgs/by-name/au/augustus/package.nix
@@ -62,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       Thra11
+      matteopacini
     ];
   };
 })
diff --git a/pkgs/by-name/co/corsix-th/package.nix b/pkgs/by-name/co/corsix-th/package.nix
index b14fe09d44b0..47ed833bfb6c 100644
--- a/pkgs/by-name/co/corsix-th/package.nix
+++ b/pkgs/by-name/co/corsix-th/package.nix
@@ -94,6 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       hughobrien
+      matteopacini
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
diff --git a/pkgs/by-name/de/dedup-darwin/package.nix b/pkgs/by-name/de/dedup-darwin/package.nix
index 4048cb6d8309..9f177323afb5 100644
--- a/pkgs/by-name/de/dedup-darwin/package.nix
+++ b/pkgs/by-name/de/dedup-darwin/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Darwin utility to replace duplicate file data with a copy-on-write clone";
     homepage = "https://github.com/ttkb-oss/dedup";
     license = lib.licenses.bsd2;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.matteopacini ];
     platforms = lib.platforms.darwin;
     mainProgram = "dedup";
   };
diff --git a/pkgs/by-name/dv/dvdisaster/package.nix b/pkgs/by-name/dv/dvdisaster/package.nix
index 88f181228e55..ce7cc41236e9 100644
--- a/pkgs/by-name/dv/dvdisaster/package.nix
+++ b/pkgs/by-name/dv/dvdisaster/package.nix
@@ -110,7 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.matteopacini ];
     mainProgram = "dvdisaster";
     # Tests are not parallelized, and take a long time to run (1-3 hours, depending on CPU)
     # Max observed time: ~4 hours on a "big-parallel" builder
diff --git a/pkgs/by-name/ea/easyaudiosync/package.nix b/pkgs/by-name/ea/easyaudiosync/package.nix
index 266316043013..27eccb8f6ae9 100644
--- a/pkgs/by-name/ea/easyaudiosync/package.nix
+++ b/pkgs/by-name/ea/easyaudiosync/package.nix
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/complexlogic/EasyAudioSync";
     license = lib.licenses.unlicense;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ matteopacini ];
     platforms = with lib.platforms; linux ++ darwin;
   };
 })
diff --git a/pkgs/by-name/ea/easytag/package.nix b/pkgs/by-name/ea/easytag/package.nix
index c57c71527290..a4a9f7df38b5 100644
--- a/pkgs/by-name/ea/easytag/package.nix
+++ b/pkgs/by-name/ea/easytag/package.nix
@@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
     mainProgram = "easytag";
     homepage = "https://gitlab.gnome.org/GNOME/easytag";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ matteopacini ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
diff --git a/pkgs/by-name/gd/gdevelop/package.nix b/pkgs/by-name/gd/gdevelop/package.nix
index cbf6968c14bb..31a49de1bfec 100644
--- a/pkgs/by-name/gd/gdevelop/package.nix
+++ b/pkgs/by-name/gd/gdevelop/package.nix
@@ -14,6 +14,7 @@ let
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [
       tombert
+      matteopacini
     ];
     mainProgram = "gdevelop";
     platforms = [ "x86_64-linux" ] ++ lib.platforms.darwin;
diff --git a/pkgs/by-name/ju/julius/package.nix b/pkgs/by-name/ju/julius/package.nix
index a2ad4009d5c4..9c2c15c80847 100644
--- a/pkgs/by-name/ju/julius/package.nix
+++ b/pkgs/by-name/ju/julius/package.nix
@@ -64,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       Thra11
+      matteopacini
     ];
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/ke/kew/package.nix b/pkgs/by-name/ke/kew/package.nix
index 79cfe1f63c51..b4fd92f41dcd 100644
--- a/pkgs/by-name/ke/kew/package.nix
+++ b/pkgs/by-name/ke/kew/package.nix
@@ -106,6 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       demine
       ddogfoodd
+      matteopacini
     ];
     mainProgram = "kew";
   };
diff --git a/pkgs/by-name/ke/keycastr/package.nix b/pkgs/by-name/ke/keycastr/package.nix
index 6c2033ba3e81..6763809f126f 100644
--- a/pkgs/by-name/ke/keycastr/package.nix
+++ b/pkgs/by-name/ke/keycastr/package.nix
@@ -31,7 +31,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Open-source keystroke visualizer";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.darwin;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ matteopacini ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 })
diff --git a/pkgs/by-name/lo/loopwm/package.nix b/pkgs/by-name/lo/loopwm/package.nix
index 84cefbb69079..de60e517b780 100644
--- a/pkgs/by-name/lo/loopwm/package.nix
+++ b/pkgs/by-name/lo/loopwm/package.nix
@@ -43,7 +43,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "macOS Window management made elegant";
     homepage = "https://github.com/MrKai77/Loop";
     license = lib.licenses.gpl3Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ matteopacini ];
     mainProgram = "loopwm";
     platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
diff --git a/pkgs/by-name/ne/needle/package.nix b/pkgs/by-name/ne/needle/package.nix
index 247b752d2d9d..b8297255e4b6 100644
--- a/pkgs/by-name/ne/needle/package.nix
+++ b/pkgs/by-name/ne/needle/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/uber/needle";
     license = lib.licenses.asl20;
     mainProgram = "needle";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ matteopacini ];
     platforms = lib.platforms.darwin;
   };
 }
diff --git a/pkgs/by-name/nz/nzbhydra2/package.nix b/pkgs/by-name/nz/nzbhydra2/package.nix
index a5d6ea163d67..c7045bf68252 100644
--- a/pkgs/by-name/nz/nzbhydra2/package.nix
+++ b/pkgs/by-name/nz/nzbhydra2/package.nix
@@ -135,6 +135,7 @@ maven.buildMavenPackage {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       AAAAAASomeThingsFailToEvaluate
+      matteopacini
     ];
     platforms = lib.platforms.linux;
     mainProgram = "nzbhydra2";
diff --git a/pkgs/by-name/op/opensupaplex/package.nix b/pkgs/by-name/op/opensupaplex/package.nix
index d52d077ac5e6..996705dd82ba 100644
--- a/pkgs/by-name/op/opensupaplex/package.nix
+++ b/pkgs/by-name/op/opensupaplex/package.nix
@@ -105,7 +105,10 @@ stdenv.mkDerivation (finalAttrs: {
         gpl3Only
         mit
       ];
-    maintainers = with lib.maintainers; [ keenanweaver ];
+    maintainers = with lib.maintainers; [
+      keenanweaver
+      matteopacini
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "opensupaplex";
   };
diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
index 619d69e2ac15..6d5a9a8dfb9c 100644
--- a/pkgs/by-name/pc/pcsx2/package.nix
+++ b/pkgs/by-name/pc/pcsx2/package.nix
@@ -167,6 +167,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       _0david0mp
       govanify
+      matteopacini
     ];
     platforms = lib.systems.inspect.patternLogicalAnd lib.systems.inspect.patterns.isLinux lib.systems.inspect.patterns.isx86_64;
   };
diff --git a/pkgs/by-name/pr/protoc-gen-swift/package.nix b/pkgs/by-name/pr/protoc-gen-swift/package.nix
index b4dcfebfc32e..6ee369f73233 100644
--- a/pkgs/by-name/pr/protoc-gen-swift/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-swift/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Protobuf plugin for generating Swift code";
     homepage = "https://github.com/apple/swift-protobuf";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ matteopacini ];
     mainProgram = "protoc-gen-swift";
     inherit (swift.meta) platforms badPlatforms;
   };
diff --git a/pkgs/by-name/pr/protonmail-desktop/package.nix b/pkgs/by-name/pr/protonmail-desktop/package.nix
index e4d07fd5f9e2..6b1bfe239da4 100644
--- a/pkgs/by-name/pr/protonmail-desktop/package.nix
+++ b/pkgs/by-name/pr/protonmail-desktop/package.nix
@@ -87,6 +87,7 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       rsniezek
+      matteopacini
     ];
     platforms = [
       "x86_64-linux"
diff --git a/pkgs/by-name/pr/proxyman/package.nix b/pkgs/by-name/pr/proxyman/package.nix
index 64f9174d70ab..5e68fd64ca25 100644
--- a/pkgs/by-name/pr/proxyman/package.nix
+++ b/pkgs/by-name/pr/proxyman/package.nix
@@ -57,6 +57,7 @@ let
     mainProgram = "proxyman";
     maintainers = with lib.maintainers; [
       nilathedragon
+      matteopacini
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
diff --git a/pkgs/by-name/re/realm-studio/package.nix b/pkgs/by-name/re/realm-studio/package.nix
index 7b78f071b36e..8867fd8e200d 100644
--- a/pkgs/by-name/re/realm-studio/package.nix
+++ b/pkgs/by-name/re/realm-studio/package.nix
@@ -29,7 +29,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Visual tool to view, edit, and model Realm databases";
     homepage = "https://www.mongodb.com/docs/atlas/device-sdks/studio/";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ matteopacini ];
     platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
diff --git a/pkgs/by-name/sh/shipwright/package.nix b/pkgs/by-name/sh/shipwright/package.nix
index 5095ae5cbf8f..4d0a91744655 100644
--- a/pkgs/by-name/sh/shipwright/package.nix
+++ b/pkgs/by-name/sh/shipwright/package.nix
@@ -294,7 +294,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "PC port of Ocarina of Time with modern controls, widescreen, high-resolution, and more";
     mainProgram = "soh";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ qubitnano ];
+    maintainers = with lib.maintainers; [
+      qubitnano
+      matteopacini
+    ];
     license = with lib.licenses; [
       # libultraship, Torch
       mit
diff --git a/pkgs/by-name/sp/spotify/darwin.nix b/pkgs/by-name/sp/spotify/darwin.nix
index cd5ce82dd606..232908720a79 100644
--- a/pkgs/by-name/sp/spotify/darwin.nix
+++ b/pkgs/by-name/sp/spotify/darwin.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation {
 
   meta = meta // {
     maintainers = with lib.maintainers; [
+      matteopacini
       Enzime
     ];
   };
diff --git a/pkgs/by-name/sw/swiftbar/package.nix b/pkgs/by-name/sw/swiftbar/package.nix
index a65bc95344c5..d110a3c3a0ef 100644
--- a/pkgs/by-name/sw/swiftbar/package.nix
+++ b/pkgs/by-name/sw/swiftbar/package.nix
@@ -42,6 +42,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ matteopacini ];
   };
 })
diff --git a/pkgs/by-name/sw/swiftlint/package.nix b/pkgs/by-name/sw/swiftlint/package.nix
index 98fe4b18ed6c..2fa751c74cff 100644
--- a/pkgs/by-name/sw/swiftlint/package.nix
+++ b/pkgs/by-name/sw/swiftlint/package.nix
@@ -79,6 +79,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "swiftlint";
     maintainers = with lib.maintainers; [
+      matteopacini
       DimitarNestorov
     ];
     platforms = lib.attrNames sources.platforms;
diff --git a/pkgs/by-name/sy/sysmenu/package.nix b/pkgs/by-name/sy/sysmenu/package.nix
index 6fae41ea6b22..27525dcc7122 100644
--- a/pkgs/by-name/sy/sysmenu/package.nix
+++ b/pkgs/by-name/sy/sysmenu/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation {
     homepage = "https://github.com/System64fumo/sysmenu";
     license = lib.licenses.wtfpl;
     mainProgram = "sysmenu";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ matteopacini ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/up/upscayl/package.nix b/pkgs/by-name/up/upscayl/package.nix
index a46655cd6b06..6874e50bb4d2 100644
--- a/pkgs/by-name/up/upscayl/package.nix
+++ b/pkgs/by-name/up/upscayl/package.nix
@@ -23,6 +23,7 @@ let
     homepage = "https://upscayl.github.io/";
     maintainers = with lib.maintainers; [
       icy-thought
+      matteopacini
     ];
     license = lib.licenses.agpl3Plus;
     platforms = [ "x86_64-linux" ] ++ lib.platforms.darwin;
diff --git a/pkgs/by-name/vi/video2x/package.nix b/pkgs/by-name/vi/video2x/package.nix
index eb89463dc8c4..8ab351a8a45f 100644
--- a/pkgs/by-name/vi/video2x/package.nix
+++ b/pkgs/by-name/vi/video2x/package.nix
@@ -89,6 +89,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.agpl3Plus;
     platforms = [ "x86_64-linux" ];
     mainProgram = "video2x";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.matteopacini ];
   };
 })
diff --git a/pkgs/by-name/xc/xcodes/package.nix b/pkgs/by-name/xc/xcodes/package.nix
index 782227cccc92..2346faaddbc1 100644
--- a/pkgs/by-name/xc/xcodes/package.nix
+++ b/pkgs/by-name/xc/xcodes/package.nix
@@ -53,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       _0x120581f
       emilytrau
+      matteopacini
     ];
     platforms = lib.platforms.darwin;
   };
diff --git a/pkgs/by-name/xe/xemu/package.nix b/pkgs/by-name/xe/xemu/package.nix
index c5234206cc92..5e2477354732 100644
--- a/pkgs/by-name/xe/xemu/package.nix
+++ b/pkgs/by-name/xe/xemu/package.nix
@@ -186,6 +186,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       iedame
       marcin-serwin
+      matteopacini
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
diff --git a/pkgs/servers/home-assistant/custom-components/octopus_energy/package.nix b/pkgs/servers/home-assistant/custom-components/octopus_energy/package.nix
index 2602fd033aa0..e2074cb0f2bd 100644
--- a/pkgs/servers/home-assistant/custom-components/octopus_energy/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/octopus_energy/package.nix
@@ -56,7 +56,7 @@ buildHomeAssistantComponent rec {
     changelog = "https://github.com/BottlecapDave/HomeAssistant-OctopusEnergy/releases/tag/v${version}";
     description = "Unofficial Home Assistant integration for interacting with Octopus Energy";
     homepage = "https://github.com/BottlecapDave/HomeAssistant-OctopusEnergy";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.matteopacini ];
     license = lib.licenses.mit;
   };
 
diff --git a/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix b/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix
index 42946331b8dd..24cca802d35b 100644
--- a/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix
@@ -21,6 +21,7 @@ buildHomeAssistantComponent rec {
     homepage = "https://github.com/thomasddn/ha-volvo-cars";
     description = "Volvo Cars Home Assistant integration";
     maintainers = with lib.maintainers; [
+      matteopacini
       seberm
     ];
     license = lib.licenses.gpl3Only;
