From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop muscaln
Date: Wed, 04 Mar 2026 16:30:01 +0000
Message-ID: <496608.patch.d469a16a933c@nixpkgs.nixlore.dev>
In-Reply-To: <496608@nixpkgs.nixlore.dev>
References: <496608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496608/commits/d469a16a933c04ad6907687b2b1f0e5e1b28b72c
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix             | 6 ------
 maintainers/team-list.nix                   | 1 -
 pkgs/by-name/ad/adriconf/package.nix        | 2 +-
 pkgs/by-name/bo/bootiso/package.nix         | 2 +-
 pkgs/by-name/fr/fritzing/package.nix        | 1 -
 pkgs/by-name/he/headset/package.nix         | 2 +-
 pkgs/by-name/pi/pico-sdk/package.nix        | 2 +-
 pkgs/by-name/pi/picotool/package.nix        | 2 +-
 pkgs/by-name/qd/qdl/package.nix             | 1 -
 pkgs/by-name/te/teams-for-linux/package.nix | 1 -
 pkgs/by-name/ti/tinygo/package.nix          | 3 +--
 pkgs/by-name/vk/vkmark/package.nix          | 2 +-
 12 files changed, 7 insertions(+), 18 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index aff362c46d0b..53a624f26e61 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18331,12 +18331,6 @@
     githubId = 25388474;
     name = "Matej Urbas";
   };
-  muscaln = {
-    email = "muscaln@protonmail.com";
-    github = "muscaln";
-    githubId = 96225281;
-    name = "Mustafa Çalışkan";
-  };
   mushrowan = {
     email = "roarch@proton.me";
     name = "Rowan";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index bad67fd029fe..f0ca74985666 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -783,7 +783,6 @@ with lib.maintainers;
     members = [
       bobby285271
       romildo
-      muscaln
     ];
     scope = "Maintain Xfce desktop environment and related packages.";
     shortName = "Xfce";
diff --git a/pkgs/by-name/ad/adriconf/package.nix b/pkgs/by-name/ad/adriconf/package.nix
index 550cd42d469d..2313b076169c 100644
--- a/pkgs/by-name/ad/adriconf/package.nix
+++ b/pkgs/by-name/ad/adriconf/package.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://gitlab.freedesktop.org/mesa/adriconf/-/releases/v${finalAttrs.version}";
     description = "GUI tool used to configure open source graphics drivers";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ muscaln ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "adriconf";
   };
diff --git a/pkgs/by-name/bo/bootiso/package.nix b/pkgs/by-name/bo/bootiso/package.nix
index 38a7d7a3d540..6b19a5792156 100644
--- a/pkgs/by-name/bo/bootiso/package.nix
+++ b/pkgs/by-name/bo/bootiso/package.nix
@@ -67,7 +67,7 @@ stdenvNoCC.mkDerivation rec {
     description = "Script for securely creating a bootable USB device from one image file";
     homepage = "https://github.com/jsamr/bootiso";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ muscaln ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     mainProgram = "bootiso";
   };
diff --git a/pkgs/by-name/fr/fritzing/package.nix b/pkgs/by-name/fr/fritzing/package.nix
index 92ed4b12e155..87c31bd6b60c 100644
--- a/pkgs/by-name/fr/fritzing/package.nix
+++ b/pkgs/by-name/fr/fritzing/package.nix
@@ -131,7 +131,6 @@ stdenv.mkDerivation {
     ];
     maintainers = with lib.maintainers; [
       robberer
-      muscaln
     ];
     platforms = lib.platforms.unix;
     mainProgram = "Fritzing";
diff --git a/pkgs/by-name/he/headset/package.nix b/pkgs/by-name/he/headset/package.nix
index 3f17b75a67e0..867100cbaca3 100644
--- a/pkgs/by-name/he/headset/package.nix
+++ b/pkgs/by-name/he/headset/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://headsetapp.co/";
     license = lib.licenses.mit;
     platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ muscaln ];
+    maintainers = [ ];
     mainProgram = "headset";
   };
 })
diff --git a/pkgs/by-name/pi/pico-sdk/package.nix b/pkgs/by-name/pi/pico-sdk/package.nix
index b478f4914c2a..d3eef5b2c4dc 100644
--- a/pkgs/by-name/pi/pico-sdk/package.nix
+++ b/pkgs/by-name/pi/pico-sdk/package.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/raspberrypi/pico-sdk";
     changelog = "https://github.com/raspberrypi/pico-sdk/releases/tag/${finalAttrs.version}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ muscaln ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/pi/picotool/package.nix b/pkgs/by-name/pi/picotool/package.nix
index c1051c67040c..813306331329 100644
--- a/pkgs/by-name/pi/picotool/package.nix
+++ b/pkgs/by-name/pi/picotool/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/raspberrypi/picotool/releases/tag/${finalAttrs.version}";
     mainProgram = "picotool";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ muscaln ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/qd/qdl/package.nix b/pkgs/by-name/qd/qdl/package.nix
index 5e51f74c185b..3817764fad76 100644
--- a/pkgs/by-name/qd/qdl/package.nix
+++ b/pkgs/by-name/qd/qdl/package.nix
@@ -39,7 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Tool for flashing images to Qualcomm devices";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
-      muscaln
       anas
       numinit
     ];
diff --git a/pkgs/by-name/te/teams-for-linux/package.nix b/pkgs/by-name/te/teams-for-linux/package.nix
index 08e70c0540c0..cab1eea8d78b 100644
--- a/pkgs/by-name/te/teams-for-linux/package.nix
+++ b/pkgs/by-name/te/teams-for-linux/package.nix
@@ -127,7 +127,6 @@ buildNpmPackage rec {
     homepage = "https://github.com/IsmaelMartinez/teams-for-linux";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
-      muscaln
       qjoly
       chvp
       khaneliman
diff --git a/pkgs/by-name/ti/tinygo/package.nix b/pkgs/by-name/ti/tinygo/package.nix
index 134fd6017fe6..39f152a6646e 100644
--- a/pkgs/by-name/ti/tinygo/package.nix
+++ b/pkgs/by-name/ti/tinygo/package.nix
@@ -143,8 +143,7 @@ buildGoModule rec {
     homepage = "https://tinygo.org/";
     description = "Go compiler for small places";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      muscaln
+    maintainers = [
     ];
   };
 }
diff --git a/pkgs/by-name/vk/vkmark/package.nix b/pkgs/by-name/vk/vkmark/package.nix
index 3c35f06203ac..b27af0959102 100644
--- a/pkgs/by-name/vk/vkmark/package.nix
+++ b/pkgs/by-name/vk/vkmark/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/vkmark/vkmark";
     license = with lib.licenses; [ lgpl21Plus ];
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ muscaln ];
+    maintainers = [ ];
     mainProgram = "vkmark";
   };
 })
