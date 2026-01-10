From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] treewide: rename all references to xorg.libXvMC to libxvmc
Date: Sat, 10 Jan 2026 21:52:42 +0000
Message-ID: <478832.patch.d6d5195178c5@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/d6d5195178c552c165b6965e9206df0ddd58ba20
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/video/mythtv/default.nix | 4 ++--
 pkgs/by-name/et/etterna/package.nix        | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/mythtv/default.nix b/pkgs/applications/video/mythtv/default.nix
index b62d8eabbaad..b71fcf6c589b 100644
--- a/pkgs/applications/video/mythtv/default.nix
+++ b/pkgs/applications/video/mythtv/default.nix
@@ -22,7 +22,7 @@
   libx11,
   libXv,
   libxrandr,
-  libXvMC,
+  libxvmc,
   libxinerama,
   libXxf86vm,
   libxmu,
@@ -77,7 +77,7 @@ mkDerivation rec {
     libx11
     libXv
     libxrandr
-    libXvMC
+    libxvmc
     libxmu
     libxinerama
     libXxf86vm
diff --git a/pkgs/by-name/et/etterna/package.nix b/pkgs/by-name/et/etterna/package.nix
index 56fd17ea23dc..569535a18b63 100644
--- a/pkgs/by-name/et/etterna/package.nix
+++ b/pkgs/by-name/et/etterna/package.nix
@@ -9,7 +9,7 @@
   pkg-config,
   openssl,
   libGLU,
-  xorg,
+  libxvmc,
   libxrandr,
   libxinerama,
   libxext,
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxrandr
     libx11
     libxext # Needed for DPMS
-    xorg.libXvMC
+    libxvmc
   ];
 
   desktopItems = [
