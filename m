From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] treewide: rename all references to xorg.gccmakedep to gccmakedep
Date: Sat, 10 Jan 2026 21:51:08 +0000
Message-ID: <478832.patch.c68e7ae9fcfa@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/c68e7ae9fcfae2f6cafc06ad2da49d0e52cf3c0f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/nx/nx-libs/package.nix | 3 ++-
 pkgs/by-name/xl/xlife/package.nix   | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nx/nx-libs/package.nix b/pkgs/by-name/nx/nx-libs/package.nix
index 616ab0ee164c..29a20261f108 100644
--- a/pkgs/by-name/nx/nx-libs/package.nix
+++ b/pkgs/by-name/nx/nx-libs/package.nix
@@ -12,6 +12,7 @@
   pkg-config,
   which,
   xorg,
+  gccmakedep,
   libtirpc,
 }:
 stdenv.mkDerivation rec {
@@ -38,7 +39,7 @@ stdenv.mkDerivation rec {
     libtool
     pkg-config
     which
-    xorg.gccmakedep
+    gccmakedep
     xorg.imake
   ];
   buildInputs = [
diff --git a/pkgs/by-name/xl/xlife/package.nix b/pkgs/by-name/xl/xlife/package.nix
index c5519e0ddbf9..758a3b618b6a 100644
--- a/pkgs/by-name/xl/xlife/package.nix
+++ b/pkgs/by-name/xl/xlife/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchsvn,
   xorg,
+  gccmakedep,
 }:
 
 stdenv.mkDerivation {
@@ -17,7 +18,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     xorg.imake
-    xorg.gccmakedep
+    gccmakedep
   ];
   buildInputs = [ xorg.libX11 ];
 
