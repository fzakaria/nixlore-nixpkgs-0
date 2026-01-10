From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] treewide: rename all references to xorg.libXp to libxp
Date: Sat, 10 Jan 2026 21:52:35 +0000
Message-ID: <478832.patch.b6b6af373227@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/b6b6af3732277665cf105769eae0f13df597ecc7
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/mo/motif/package.nix     | 4 ++--
 pkgs/by-name/vn/vncrec/package.nix    | 4 ++--
 pkgs/by-name/xa/Xaw3d/package.nix     | 4 ++--
 pkgs/by-name/xf/xfig/package.nix      | 4 ++--
 pkgs/by-name/xo/xorgproto/package.nix | 2 +-
 5 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mo/motif/package.nix b/pkgs/by-name/mo/motif/package.nix
index 37e5ffa98c32..9e5c08cfb3d3 100644
--- a/pkgs/by-name/mo/motif/package.nix
+++ b/pkgs/by-name/mo/motif/package.nix
@@ -17,7 +17,7 @@
   libpng,
   libiconv,
   flex,
-  libXp,
+  libxp,
   libxau,
   demoSupport ? false,
 }:
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
   ];
 
   propagatedBuildInputs = [
-    libXp
+    libxp
     libxau
   ];
 
diff --git a/pkgs/by-name/vn/vncrec/package.nix b/pkgs/by-name/vn/vncrec/package.nix
index 7a00af1f135b..4c2c5e464c3a 100644
--- a/pkgs/by-name/vn/vncrec/package.nix
+++ b/pkgs/by-name/vn/vncrec/package.nix
@@ -13,7 +13,7 @@
   libsm,
   libice,
   libxpm,
-  libXp,
+  libxp,
 }:
 
 stdenv.mkDerivation {
@@ -50,7 +50,7 @@ stdenv.mkDerivation {
     libsm
     libice
     libxpm
-    libXp
+    libxp
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/xa/Xaw3d/package.nix b/pkgs/by-name/xa/Xaw3d/package.nix
index fbee11e5f793..0b33f13034cf 100644
--- a/pkgs/by-name/xa/Xaw3d/package.nix
+++ b/pkgs/by-name/xa/Xaw3d/package.nix
@@ -8,7 +8,7 @@
   libxext,
   libxmu,
   libxpm,
-  libXp,
+  libxp,
   libXt,
   xorgproto,
 }:
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libxext
     libxpm
-    libXp
+    libxp
   ];
   propagatedBuildInputs = [
     libxmu
diff --git a/pkgs/by-name/xf/xfig/package.nix b/pkgs/by-name/xf/xfig/package.nix
index bb12bb70e629..0b9450e70ba2 100644
--- a/pkgs/by-name/xf/xfig/package.nix
+++ b/pkgs/by-name/xf/xfig/package.nix
@@ -8,7 +8,7 @@
   libxpm,
   libxmu,
   libxi,
-  libXp,
+  libxp,
   Xaw3d,
   libxaw,
   libxft,
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     libxpm
     libxmu
     libxi
-    libXp
+    libxp
     Xaw3d
     libxaw
     libxft
diff --git a/pkgs/by-name/xo/xorgproto/package.nix b/pkgs/by-name/xo/xorgproto/package.nix
index f75e6d51e44c..bd44d61263cc 100644
--- a/pkgs/by-name/xo/xorgproto/package.nix
+++ b/pkgs/by-name/xo/xorgproto/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
   ];
 
-  # adds support for printproto needed for libXp
+  # adds support for printproto needed for libxp
   mesonFlags = [ "-Dlegacy=true" ];
 
   passthru = {
