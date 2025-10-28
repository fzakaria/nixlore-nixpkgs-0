From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: hardcode meta.description to a string
Date: Tue, 28 Oct 2025 23:57:00 +0000
Message-ID: <456618.patch.99323ef3a424@nixpkgs.nixlore.dev>
In-Reply-To: <456618@nixpkgs.nixlore.dev>
References: <456618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456618/commits/99323ef3a4241de460ae0b246553e02164d27667
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

celestegame: fix typo in meta description
---
 pkgs/by-name/_2/_2ship2harkinian/package.nix      | 2 +-
 pkgs/by-name/ab/abaddon/package.nix               | 2 +-
 pkgs/by-name/al/alephone/package.nix              | 2 +-
 pkgs/by-name/an/angle/package.nix                 | 2 +-
 pkgs/by-name/an/antimatter-dimensions/package.nix | 4 ++--
 pkgs/by-name/an/anvil-editor/package.nix          | 2 +-
 pkgs/by-name/an/anytype/package.nix               | 2 +-
 pkgs/by-name/ap/appflowy/package.nix              | 2 +-
 pkgs/by-name/ar/ariang/package.nix                | 4 ++--
 pkgs/by-name/ar/armitage/package.nix              | 2 +-
 pkgs/by-name/ba/ballerburg/package.nix            | 2 +-
 pkgs/by-name/bi/bite/package.nix                  | 2 +-
 pkgs/by-name/bl/blockbench/package.nix            | 2 +-
 pkgs/by-name/bl/blst/package.nix                  | 2 +-
 pkgs/by-name/bl/bluemail/package.nix              | 4 ++--
 pkgs/by-name/br/brmodelo/package.nix              | 2 +-
 pkgs/by-name/ca/camunda-modeler/package.nix       | 2 +-
 pkgs/by-name/ca/caprine/package.nix               | 2 +-
 pkgs/by-name/ce/celeste64/package.nix             | 2 +-
 pkgs/by-name/ce/celestegame/celeste.nix           | 2 +-
 pkgs/by-name/ce/celestegame/package.nix           | 2 +-
 pkgs/by-name/cl/clonehero/package.nix             | 2 +-
 pkgs/by-name/co/conduktor/package.nix             | 2 +-
 pkgs/by-name/da/daggerfall-unity/package.nix      | 2 +-
 pkgs/by-name/de/deltachat-desktop/package.nix     | 2 +-
 25 files changed, 28 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/_2/_2ship2harkinian/package.nix b/pkgs/by-name/_2/_2ship2harkinian/package.nix
index 7895f7ebc385..6a810409eeba 100644
--- a/pkgs/by-name/_2/_2ship2harkinian/package.nix
+++ b/pkgs/by-name/_2/_2ship2harkinian/package.nix
@@ -231,7 +231,7 @@ stdenv.mkDerivation (finalAttrs: {
       name = "2s2h";
       icon = "2s2h";
       exec = "2s2h";
-      comment = finalAttrs.meta.description;
+      comment = "PC port of Majora's Mask with modern controls, widescreen, high-resolution, and more";
       genericName = "2 Ship 2 Harkinian";
       desktopName = "2s2h";
       categories = [ "Game" ];
diff --git a/pkgs/by-name/ab/abaddon/package.nix b/pkgs/by-name/ab/abaddon/package.nix
index 538a35f6f8e9..db4556f64e9d 100644
--- a/pkgs/by-name/ab/abaddon/package.nix
+++ b/pkgs/by-name/ab/abaddon/package.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
       name = pname;
       exec = pname;
       desktopName = "Abaddon";
-      genericName = meta.description;
+      genericName = "Discord client reimplementation, written in C++";
       startupWMClass = pname;
       categories = [
         "Network"
diff --git a/pkgs/by-name/al/alephone/package.nix b/pkgs/by-name/al/alephone/package.nix
index 42fb25a838dc..a0926b84b17b 100644
--- a/pkgs/by-name/al/alephone/package.nix
+++ b/pkgs/by-name/al/alephone/package.nix
@@ -122,7 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
           exec = "alephone";
           genericName = "alephone";
           categories = [ "Game" ];
-          comment = meta.description;
+          comment = "Aleph One is the open source continuation of Bungie’s Marathon 2 game engine";
           inherit desktopName icon;
         };
 
diff --git a/pkgs/by-name/an/angle/package.nix b/pkgs/by-name/an/angle/package.nix
index 597c7e41ad1f..dd309e362d17 100644
--- a/pkgs/by-name/an/angle/package.nix
+++ b/pkgs/by-name/an/angle/package.nix
@@ -153,7 +153,7 @@ stdenv.mkDerivation (finalAttrs: {
     includedir=''${prefix}/include
 
     Name: angle
-    Description: ${finalAttrs.meta.description}
+    Description: Conformant OpenGL ES implementation for Windows, Mac, Linux, iOS and Android
 
     URL: ${finalAttrs.meta.homepage}
     Version: ${lib.versions.major finalAttrs.version}
diff --git a/pkgs/by-name/an/antimatter-dimensions/package.nix b/pkgs/by-name/an/antimatter-dimensions/package.nix
index bcff103c86ed..452c92e4f0bc 100644
--- a/pkgs/by-name/an/antimatter-dimensions/package.nix
+++ b/pkgs/by-name/an/antimatter-dimensions/package.nix
@@ -17,7 +17,7 @@ let
   # when this file will be available in upstream repository.
   dummyElectronApp = ./app.js;
 in
-buildNpmPackage rec {
+buildNpmPackage {
   pname = "antimatter-dimensions";
   version = "0-unstable-2025-11-20";
   src = fetchFromGitHub {
@@ -62,7 +62,7 @@ buildNpmPackage rec {
       exec = "antimatter-dimensions";
       icon = "antimatter-dimensions";
       desktopName = electronAppName;
-      comment = meta.description;
+      comment = "Idle incremental game with multiple prestige layers";
       categories = [ "Game" ];
       terminal = false;
     })
diff --git a/pkgs/by-name/an/anvil-editor/package.nix b/pkgs/by-name/an/anvil-editor/package.nix
index 380ef06b22b9..22a26221d761 100644
--- a/pkgs/by-name/an/anvil-editor/package.nix
+++ b/pkgs/by-name/an/anvil-editor/package.nix
@@ -75,7 +75,7 @@ buildGoModule (finalAttrs: {
       exec = "anvil";
       icon = "anvil";
       desktopName = "Anvil";
-      comment = finalAttrs.meta.description;
+      comment = "Graphical, multi-pane tiling editor inspired by Acme";
       categories = [
         "Utility"
         "TextEditor"
diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
index 5609b377d1cc..96f9ac964ea2 100644
--- a/pkgs/by-name/an/anytype/package.nix
+++ b/pkgs/by-name/an/anytype/package.nix
@@ -113,7 +113,7 @@ buildNpmPackage (finalAttrs: {
       exec = "anytype %U";
       icon = "anytype";
       desktopName = "Anytype";
-      comment = finalAttrs.meta.description;
+      comment = "P2P note-taking tool";
       mimeTypes = [ "x-scheme-handler/anytype" ];
       categories = [
         "Utility"
diff --git a/pkgs/by-name/ap/appflowy/package.nix b/pkgs/by-name/ap/appflowy/package.nix
index 551fa76b10a3..b06c9834fa80 100644
--- a/pkgs/by-name/ap/appflowy/package.nix
+++ b/pkgs/by-name/ap/appflowy/package.nix
@@ -114,7 +114,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     (makeDesktopItem {
       name = "appflowy";
       desktopName = "AppFlowy";
-      comment = finalAttrs.meta.description;
+      comment = "Open-source alternative to Notion";
       exec = "appflowy %U";
       icon = "appflowy";
       categories = [ "Office" ];
diff --git a/pkgs/by-name/ar/ariang/package.nix b/pkgs/by-name/ar/ariang/package.nix
index 45ec0b597869..a831568c5fdd 100644
--- a/pkgs/by-name/ar/ariang/package.nix
+++ b/pkgs/by-name/ar/ariang/package.nix
@@ -51,8 +51,8 @@ buildNpmPackage rec {
     (makeDesktopItem {
       name = pname;
       desktopName = "AriaNg";
-      genericName = meta.description;
-      comment = meta.description;
+      genericName = "Modern web frontend making aria2 easier to use";
+      comment = "Modern web frontend making aria2 easier to use";
       exec = pname;
       icon = pname;
       terminal = false;
diff --git a/pkgs/by-name/ar/armitage/package.nix b/pkgs/by-name/ar/armitage/package.nix
index cfda2a98351b..ab5da92b92ad 100644
--- a/pkgs/by-name/ar/armitage/package.nix
+++ b/pkgs/by-name/ar/armitage/package.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
       desktopName = "Armitage";
       exec = "armitage";
       icon = "armitage";
-      comment = finalAttrs.meta.description;
+      comment = "Graphical cyber attack management tool for Metasploit";
       categories = [
         "Network"
         "Security"
diff --git a/pkgs/by-name/ba/ballerburg/package.nix b/pkgs/by-name/ba/ballerburg/package.nix
index 1c3a003b68aa..56bc99d1fe28 100644
--- a/pkgs/by-name/ba/ballerburg/package.nix
+++ b/pkgs/by-name/ba/ballerburg/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
       name = "Ballerburg";
       desktopName = "Ballerburg SDL";
       exec = "_NET_WM_ICON=ballerburg ballerburg";
-      comment = finalAttrs.meta.description;
+      comment = "Classic cannon combat game";
       icon = "ballerburg";
       categories = [ "Game" ];
     })
diff --git a/pkgs/by-name/bi/bite/package.nix b/pkgs/by-name/bi/bite/package.nix
index a7032f8db0cf..825694c9c1eb 100644
--- a/pkgs/by-name/bi/bite/package.nix
+++ b/pkgs/by-name/bi/bite/package.nix
@@ -78,7 +78,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       exec = finalAttrs.meta.mainProgram;
       icon = "bite";
       desktopName = "BiTE";
-      comment = finalAttrs.meta.description;
+      comment = "Disassembler focused on comprehensive rust support";
       categories = [
         "Development"
         "Utility"
diff --git a/pkgs/by-name/bl/blockbench/package.nix b/pkgs/by-name/bl/blockbench/package.nix
index 41a5d0589a5d..9d296aa0e782 100644
--- a/pkgs/by-name/bl/blockbench/package.nix
+++ b/pkgs/by-name/bl/blockbench/package.nix
@@ -96,7 +96,7 @@ buildNpmPackage rec {
       exec = "blockbench %U";
       icon = "blockbench";
       desktopName = "Blockbench";
-      comment = meta.description;
+      comment = "Low-poly 3D modeling and animation software";
       categories = [ "3DGraphics" ];
       startupWMClass = "Blockbench";
       terminal = false;
diff --git a/pkgs/by-name/bl/blst/package.nix b/pkgs/by-name/bl/blst/package.nix
index 95b505c47143..d5498220f371 100644
--- a/pkgs/by-name/bl/blst/package.nix
+++ b/pkgs/by-name/bl/blst/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     includedir=\''${prefix}/include
 
     Name: libblst
-    Description: ${finalAttrs.meta.description}
+    Description: Multilingual BLS12-381 signature library
     URL: ${finalAttrs.meta.homepage}
     Version: ${finalAttrs.version}
 
diff --git a/pkgs/by-name/bl/bluemail/package.nix b/pkgs/by-name/bl/bluemail/package.nix
index b131da910a02..f08d36c51150 100644
--- a/pkgs/by-name/bl/bluemail/package.nix
+++ b/pkgs/by-name/bl/bluemail/package.nix
@@ -20,7 +20,7 @@
   udev,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "bluemail";
   version = "1.140.93";
 
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
       icon = "bluemail";
       exec = "bluemail";
       desktopName = "BlueMail";
-      comment = meta.description;
+      comment = "Cross platform email and calendar app, with AI features and a modern design";
       genericName = "Email Reader";
       mimeTypes = [
         "x-scheme-handler/me.blueone.linux"
diff --git a/pkgs/by-name/br/brmodelo/package.nix b/pkgs/by-name/br/brmodelo/package.nix
index 4aeeefd05799..d646a801acf0 100644
--- a/pkgs/by-name/br/brmodelo/package.nix
+++ b/pkgs/by-name/br/brmodelo/package.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
       genericName = "Entity-relationship diagramming tool";
       exec = "brmodelo";
       icon = "brmodelo";
-      comment = finalAttrs.meta.description;
+      comment = "Entity-relationship diagram tool for making conceptual and logical database models";
       categories = [
         "Development"
         "Education"
diff --git a/pkgs/by-name/ca/camunda-modeler/package.nix b/pkgs/by-name/ca/camunda-modeler/package.nix
index fde12b337f56..81bd2e3b7269 100644
--- a/pkgs/by-name/ca/camunda-modeler/package.nix
+++ b/pkgs/by-name/ca/camunda-modeler/package.nix
@@ -60,7 +60,7 @@ stdenvNoCC.mkDerivation rec {
         "camunda"
       ];
       genericName = "Process Modeling Tool";
-      comment = meta.description;
+      comment = "Integrated modeling solution for BPMN, DMN and Forms based on bpmn.io";
       mimeTypes = [
         "application/bpmn"
         "application/cmmn"
diff --git a/pkgs/by-name/ca/caprine/package.nix b/pkgs/by-name/ca/caprine/package.nix
index 18161241ebc4..f61944c0a185 100644
--- a/pkgs/by-name/ca/caprine/package.nix
+++ b/pkgs/by-name/ca/caprine/package.nix
@@ -71,7 +71,7 @@ buildNpmPackage rec {
       exec = "caprine %U";
       icon = "caprine";
       desktopName = "Caprine";
-      comment = meta.description;
+      comment = "Elegant Facebook Messenger desktop app";
       categories = [
         "Network"
         "InstantMessaging"
diff --git a/pkgs/by-name/ce/celeste64/package.nix b/pkgs/by-name/ce/celeste64/package.nix
index fbb8d0849c61..dfa86abc1182 100644
--- a/pkgs/by-name/ce/celeste64/package.nix
+++ b/pkgs/by-name/ce/celeste64/package.nix
@@ -70,7 +70,7 @@ buildDotnetModule rec {
     (makeDesktopItem {
       name = "Celeste64";
       exec = "Celeste64";
-      comment = meta.description;
+      comment = "Celeste 64: Fragments of the Mountain";
       desktopName = "Celeste64";
       genericName = "Celeste64";
       icon = "Celeste64";
diff --git a/pkgs/by-name/ce/celestegame/celeste.nix b/pkgs/by-name/ce/celestegame/celeste.nix
index 2c7900602d20..8e0ca25984ad 100644
--- a/pkgs/by-name/ce/celestegame/celeste.nix
+++ b/pkgs/by-name/ce/celestegame/celeste.nix
@@ -33,7 +33,7 @@ let
   pname = "celeste-unwrapped";
   version = "1.4.0.0";
   downloadPage = "https://maddymakesgamesinc.itch.io/celeste";
-  description = "2D platformer game about climing a mountain";
+  description = "2D platformer game about climbing a mountain";
   phome = "$out/lib/Celeste";
 
   launchFlags' =
diff --git a/pkgs/by-name/ce/celestegame/package.nix b/pkgs/by-name/ce/celestegame/package.nix
index e67c0a2749cd..bf5421ec2b73 100644
--- a/pkgs/by-name/ce/celestegame/package.nix
+++ b/pkgs/by-name/ce/celestegame/package.nix
@@ -70,7 +70,7 @@ let
     name = "Celeste";
     desktopName = "Celeste";
     genericName = "Celeste";
-    comment = celeste.meta.description;
+    comment = "2D platformer game about climbing a mountain";
     exec = executableName;
     icon = "Celeste";
     categories = [ "Game" ];
diff --git a/pkgs/by-name/cl/clonehero/package.nix b/pkgs/by-name/cl/clonehero/package.nix
index 9dcdf42391d4..aafc7f36f68e 100644
--- a/pkgs/by-name/cl/clonehero/package.nix
+++ b/pkgs/by-name/cl/clonehero/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
   desktopItem = makeDesktopItem {
     name = "clonehero";
     desktopName = "Clone Hero";
-    comment = finalAttrs.meta.description;
+    comment = "Clone of Guitar Hero and Rockband-style games";
     icon = "clonehero";
     exec = "clonehero";
     categories = [ "Game" ];
diff --git a/pkgs/by-name/co/conduktor/package.nix b/pkgs/by-name/co/conduktor/package.nix
index ee86a659cacd..049a718625ba 100644
--- a/pkgs/by-name/co/conduktor/package.nix
+++ b/pkgs/by-name/co/conduktor/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
       type = "Application";
       name = "conduktor";
       desktopName = "Conduktor";
-      genericName = finalAttrs.meta.description;
+      genericName = "Apache Kafka Desktop Client";
       exec = "conduktor";
       icon = fetchurl {
         url = "https://github.com/conduktor/builds/raw/v${finalAttrs.version}/.github/resources/Conduktor.png";
diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
index 2a94cbc6b451..6fe693d9260a 100644
--- a/pkgs/by-name/da/daggerfall-unity/package.nix
+++ b/pkgs/by-name/da/daggerfall-unity/package.nix
@@ -92,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     (makeDesktopItem {
       name = "daggerfall-unity";
       desktopName = "Daggerfall Unity";
-      comment = finalAttrs.meta.description;
+      comment = "Open source recreation of Daggerfall in the Unity engine";
       icon = "daggerfall-unity";
       exec = finalAttrs.meta.mainProgram;
       categories = [ "Game" ];
diff --git a/pkgs/by-name/de/deltachat-desktop/package.nix b/pkgs/by-name/de/deltachat-desktop/package.nix
index 31ca39af8b13..25bccebfea1a 100644
--- a/pkgs/by-name/de/deltachat-desktop/package.nix
+++ b/pkgs/by-name/de/deltachat-desktop/package.nix
@@ -126,7 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
     icon = "deltachat";
     desktopName = "Delta Chat";
     genericName = "Delta Chat";
-    comment = finalAttrs.meta.description;
+    comment = "Email-based instant messaging for Desktop";
     categories = [
       "Network"
       "InstantMessaging"
