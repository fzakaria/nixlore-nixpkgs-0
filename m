From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] treewide: rename all references to xorg.bdftopcf to bdftopcf
Date: Sat, 10 Jan 2026 21:51:06 +0000
Message-ID: <478832.patch.2ad97206014c@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/2ad97206014ceca70a03042b127140d8d7d8cdb7
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ef/efont-unicode/package.nix | 3 ++-
 pkgs/by-name/xq/xquartz/package.nix       | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ef/efont-unicode/package.nix b/pkgs/by-name/ef/efont-unicode/package.nix
index 2c8d7c2c42b3..7a867b1cad29 100644
--- a/pkgs/by-name/ef/efont-unicode/package.nix
+++ b/pkgs/by-name/ef/efont-unicode/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   libfaketime,
   xorg,
+  bdftopcf,
 }:
 
 stdenv.mkDerivation rec {
@@ -17,7 +18,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     libfaketime
-    xorg.bdftopcf
+    bdftopcf
     xorg.fonttosfnt
     xorg.mkfontscale
   ];
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index fe39f5ede07d..962a2fb2c251 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  bdftopcf,
   font-encodings,
   mkfontscale,
   font-alias,
@@ -116,7 +117,7 @@ let
     # xorg
     xlsfonts
     xfontsel
-    xorg.bdftopcf
+    bdftopcf
     xorg.fontutil
     xorg.iceauth
     xorg.libXpm
