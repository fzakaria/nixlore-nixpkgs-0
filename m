From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] treewide: rename all references to xorg.xeyes to xeyes
Date: Sat, 10 Jan 2026 21:51:35 +0000
Message-ID: <478832.patch.55cedb3f3274@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/55cedb3f3274f5550ec3fc27073f28c6315881f4
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/al/alttab/package.nix                 | 3 ++-
 pkgs/by-name/xq/xquartz/package.nix                | 3 ++-
 pkgs/development/python-modules/xcffib/default.nix | 3 ++-
 3 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alttab/package.nix b/pkgs/by-name/al/alttab/package.nix
index 0695c17551de..b44ef82f08b8 100644
--- a/pkgs/by-name/al/alttab/package.nix
+++ b/pkgs/by-name/al/alttab/package.nix
@@ -13,6 +13,7 @@
   which,
   xnee,
   xorg,
+  xeyes,
   python3Packages,
 }:
 
@@ -58,7 +59,7 @@ stdenv.mkDerivation rec {
     python3Packages.xvfbwrapper
     which
     xnee
-    xorg.xeyes
+    xeyes
     xorg.xprop
   ];
 
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index fd39cd5bbb31..b2ce8a7080ff 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xeyes,
   xev,
   xdriinfo,
   xdpyinfo,
@@ -157,7 +158,7 @@ let
     xdpyinfo
     xdriinfo
     xev
-    xorg.xeyes
+    xeyes
     xorg.xfs
     xorg.xgamma
     xorg.xhost
diff --git a/pkgs/development/python-modules/xcffib/default.nix b/pkgs/development/python-modules/xcffib/default.nix
index 71e9378f45e2..2a67d6fccad4 100644
--- a/pkgs/development/python-modules/xcffib/default.nix
+++ b/pkgs/development/python-modules/xcffib/default.nix
@@ -5,6 +5,7 @@
   fetchPypi,
   pytestCheckHook,
   xorg,
+  xeyes,
   libxcb,
 }:
 
@@ -29,7 +30,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-    xorg.xeyes
+    xeyes
     xorg.xvfb
   ];
 
