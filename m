From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] treewide: rename all references to xorg.luit to luit
Date: Sat, 10 Jan 2026 21:51:18 +0000
Message-ID: <478832.patch.eff13b0204fc@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/eff13b0204fc2a131c834fd6e0801d4c6c4c9734
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xq/xquartz/package.nix | 3 ++-
 pkgs/by-name/xt/xterm/package.nix   | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index afe2b248f8f6..5af4d67b1554 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  luit,
   lndir,
   iceauth,
   bdftopcf,
@@ -124,7 +125,7 @@ let
     iceauth
     xorg.libXpm
     lndir
-    xorg.luit
+    luit
     xorg.makedepend
     xorg.mkfontscale
     xorg.mkfontscale
diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
index bce051e71103..12c621db909d 100644
--- a/pkgs/by-name/xt/xterm/package.nix
+++ b/pkgs/by-name/xt/xterm/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   xorg,
+  luit,
   ncurses,
   freetype,
   fontconfig,
@@ -47,7 +48,7 @@ stdenv.mkDerivation rec {
     ncurses
     freetype
     xorg.libXft
-    xorg.luit
+    luit
   ];
 
   configureFlags = [
