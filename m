From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] treewide: rename all references to xorg.imake to imake
Date: Sat, 10 Jan 2026 21:51:10 +0000
Message-ID: <478832.patch.ca34f16c3ae1@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/ca34f16c3ae1648b4c2f766ac33a529203137c0d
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
index 29a20261f108..a0150da77155 100644
--- a/pkgs/by-name/nx/nx-libs/package.nix
+++ b/pkgs/by-name/nx/nx-libs/package.nix
@@ -12,6 +12,7 @@
   pkg-config,
   which,
   xorg,
+  imake,
   gccmakedep,
   libtirpc,
 }:
@@ -40,7 +41,7 @@ stdenv.mkDerivation rec {
     pkg-config
     which
     gccmakedep
-    xorg.imake
+    imake
   ];
   buildInputs = [
     libjpeg_turbo
diff --git a/pkgs/by-name/xl/xlife/package.nix b/pkgs/by-name/xl/xlife/package.nix
index 758a3b618b6a..58311fa9cd89 100644
--- a/pkgs/by-name/xl/xlife/package.nix
+++ b/pkgs/by-name/xl/xlife/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchsvn,
   xorg,
+  imake,
   gccmakedep,
 }:
 
@@ -17,7 +18,7 @@ stdenv.mkDerivation {
   };
 
   nativeBuildInputs = [
-    xorg.imake
+    imake
     gccmakedep
   ];
   buildInputs = [ xorg.libX11 ];
