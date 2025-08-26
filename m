From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] maintainers: drop srghma
Date: Tue, 26 Aug 2025 10:39:15 +0000
Message-ID: <437078.patch.6027a812f9f9@nixpkgs.nixlore.dev>
In-Reply-To: <437078@nixpkgs.nixlore.dev>
References: <437078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437078/commits/6027a812f9f9d661b7ebcd41a7f7ecb4a811126e
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub account doesn't exist anymore.
---
 maintainers/maintainer-list.nix                    | 6 ------
 pkgs/applications/graphics/image_optim/default.nix | 1 -
 pkgs/by-name/hu/hubstaff/package.nix               | 1 -
 pkgs/by-name/i3/i3-volume/package.nix              | 1 -
 pkgs/by-name/jp/jpeg-archive/package.nix           | 1 -
 pkgs/by-name/sa/safeeyes/package.nix               | 1 -
 pkgs/by-name/so/sozi/package.nix                   | 1 -
 pkgs/by-name/yo/youtubeuploader/package.nix        | 1 -
 8 files changed, 13 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 821e8536e66b..237da04cc294 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24136,12 +24136,6 @@
     githubId = 20484159;
     keys = [ { fingerprint = "F246 425A 7650 6F37 0552  BA8D DEA9 C405 09D9 65F5"; } ];
   };
-  srghma = {
-    email = "srghma@gmail.com";
-    github = "srghma";
-    githubId = 7573215;
-    name = "Sergei Khoma";
-  };
   srgom = {
     github = "SRGOM";
     githubId = 8103619;
diff --git a/pkgs/applications/graphics/image_optim/default.nix b/pkgs/applications/graphics/image_optim/default.nix
index cf3f813906c6..28d8b62a1864 100644
--- a/pkgs/applications/graphics/image_optim/default.nix
+++ b/pkgs/applications/graphics/image_optim/default.nix
@@ -86,7 +86,6 @@ bundlerApp {
     homepage = "https://github.com/toy/image_optim";
     license = licenses.mit;
     maintainers = with maintainers; [
-      srghma
       nicknovitski
     ];
     platforms = platforms.all;
diff --git a/pkgs/by-name/hu/hubstaff/package.nix b/pkgs/by-name/hu/hubstaff/package.nix
index 6fa289874cbf..cc98dc0695ce 100644
--- a/pkgs/by-name/hu/hubstaff/package.nix
+++ b/pkgs/by-name/hu/hubstaff/package.nix
@@ -131,7 +131,6 @@ stdenv.mkDerivation {
     platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [
       michalrus
-      srghma
     ];
   };
 }
diff --git a/pkgs/by-name/i3/i3-volume/package.nix b/pkgs/by-name/i3/i3-volume/package.nix
index b91e64e7e78d..281a1d505f4e 100644
--- a/pkgs/by-name/i3/i3-volume/package.nix
+++ b/pkgs/by-name/i3/i3-volume/package.nix
@@ -54,7 +54,6 @@ stdenv.mkDerivation rec {
       Works with any window manager, such as [i3wm](https://i3wm.org/), [bspwm](https://github.com/baskerville/bspwm), and [KDE](https://kde.org/), as a standalone script, or with statusbars such as [polybar](https://github.com/polybar/polybar), [i3blocks](https://github.com/vivien/i3blocks), [i3status](https://github.com/i3/i3status), and more.
     '';
     homepage = "https://github.com/hastinbe/i3-volume";
-    maintainers = with lib.maintainers; [ srghma ];
     mainProgram = "i3-volume";
     license = lib.licenses.gpl2;
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/jp/jpeg-archive/package.nix b/pkgs/by-name/jp/jpeg-archive/package.nix
index dc893d758842..7b0378949874 100644
--- a/pkgs/by-name/jp/jpeg-archive/package.nix
+++ b/pkgs/by-name/jp/jpeg-archive/package.nix
@@ -52,7 +52,6 @@ stdenv.mkDerivation {
     description = "Utilities for archiving photos for saving to long term storage or serving over the web";
     homepage = "https://github.com/danielgtaylor/jpeg-archive";
     license = licenses.mit;
-    maintainers = [ maintainers.srghma ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/by-name/sa/safeeyes/package.nix b/pkgs/by-name/sa/safeeyes/package.nix
index dcce05e55338..fab52609c849 100644
--- a/pkgs/by-name/sa/safeeyes/package.nix
+++ b/pkgs/by-name/sa/safeeyes/package.nix
@@ -81,7 +81,6 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "http://slgobinath.github.io/SafeEyes";
     description = "Protect your eyes from eye strain using this simple and beautiful, yet extensible break reminder. A Free and Open Source Linux alternative to EyeLeo";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ srghma ];
     platforms = platforms.linux;
     mainProgram = "safeeyes";
   };
diff --git a/pkgs/by-name/so/sozi/package.nix b/pkgs/by-name/so/sozi/package.nix
index 6492cb32e6c1..43c30a8df907 100644
--- a/pkgs/by-name/so/sozi/package.nix
+++ b/pkgs/by-name/so/sozi/package.nix
@@ -37,7 +37,6 @@ appimageTools.wrapType2 {
     homepage = "https://sozi.baierouge.fr/";
     license = lib.licenses.mpl20;
     mainProgram = "sozi";
-    maintainers = with lib.maintainers; [ srghma ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
diff --git a/pkgs/by-name/yo/youtubeuploader/package.nix b/pkgs/by-name/yo/youtubeuploader/package.nix
index 803e5b2fa57b..9c84ab595662 100644
--- a/pkgs/by-name/yo/youtubeuploader/package.nix
+++ b/pkgs/by-name/yo/youtubeuploader/package.nix
@@ -35,7 +35,6 @@ buildGoModule rec {
     homepage = "https://github.com/porjo/youtubeuploader";
     changelog = "https://github.com/porjo/youtubeuploader/releases/tag/v${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ srghma ];
     mainProgram = "youtubeuploader";
     platforms = lib.platforms.unix;
   };
