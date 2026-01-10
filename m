From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] treewide: rename all references to xorg.xkbutils to xkbutils
Date: Sat, 10 Jan 2026 21:51:43 +0000
Message-ID: <478832.patch.868affc3d801@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/868affc3d80112dd5e42c90edfb525fb285e2b72
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/su/surf-display/package.nix | 3 ++-
 pkgs/by-name/xq/xquartz/package.nix      | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/surf-display/package.nix b/pkgs/by-name/su/surf-display/package.nix
index 82abc8d1a26e..a395d8a8519e 100644
--- a/pkgs/by-name/su/surf-display/package.nix
+++ b/pkgs/by-name/su/surf-display/package.nix
@@ -9,6 +9,7 @@
   xdotool,
   unclutter,
   xorg,
+  xkbutils,
   pulseaudio,
   xprintidle-ng,
 }:
@@ -33,7 +34,7 @@ stdenv.mkDerivation rec {
     xprintidle-ng
     xdotool
     xorg.xmodmap
-    xorg.xkbutils
+    xkbutils
     unclutter
   ];
 
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index b237fa44356f..3200f80a9582 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xkbutils,
   xkbevd,
   xkbcomp,
   xinput,
@@ -172,7 +173,7 @@ let
     xinput
     xkbcomp
     xkbevd
-    xorg.xkbutils
+    xkbutils
     xorg.xkill
     xorg.xlsatoms
     xorg.xlsclients
