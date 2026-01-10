From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] treewide: rename all references to xorg.xwd to xwd
Date: Sat, 10 Jan 2026 21:52:00 +0000
Message-ID: <478832.patch.25a1aee86028@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/25a1aee86028be1c4a5f5dc29918b536ca446183
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/tt/ttygif/package.nix  | 4 ++--
 pkgs/by-name/xq/xquartz/package.nix | 3 ++-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tt/ttygif/package.nix b/pkgs/by-name/tt/ttygif/package.nix
index 81b76298d728..93ec84f151f4 100644
--- a/pkgs/by-name/tt/ttygif/package.nix
+++ b/pkgs/by-name/tt/ttygif/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   makeWrapper,
   imagemagick,
-  xorg,
+  xwd,
 }:
 
 stdenv.mkDerivation rec {
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
       --prefix PATH : ${
         lib.makeBinPath [
           imagemagick
-          xorg.xwd
+          xwd
         ]
       }
   '';
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index db8c270f4cf3..3cea510beed6 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xwd,
   xvinfo,
   xset,
   xsetroot,
@@ -200,7 +201,7 @@ let
     xset
     xsetroot
     xvinfo
-    xorg.xwd
+    xwd
     xorg.xwininfo
     xorg.xwud
   ];
