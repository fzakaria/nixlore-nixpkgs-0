From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/31] various: rename references from libXxf86misc to libxxf86misc
Date: Thu, 05 Feb 2026 21:16:22 +0000
Message-ID: <487427.patch.4d87e5821ef1@nixpkgs.nixlore.dev>
In-Reply-To: <487427@nixpkgs.nixlore.dev>
References: <487427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487427/commits/4d87e5821ef126e944d73acb32e5763239712600
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xp/xpilot-ng/package.nix          | 4 ++--
 pkgs/development/libraries/allegro/5.nix       | 4 ++--
 pkgs/development/libraries/allegro/default.nix | 4 ++--
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/xp/xpilot-ng/package.nix b/pkgs/by-name/xp/xpilot-ng/package.nix
index 9bb85d4d2dc4..1b5513763f13 100644
--- a/pkgs/by-name/xp/xpilot-ng/package.nix
+++ b/pkgs/by-name/xp/xpilot-ng/package.nix
@@ -12,7 +12,7 @@
   SDL_ttf,
   SDL_image,
   zlib,
-  libXxf86misc,
+  libxxf86misc,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xpilot-ng";
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     expat
     zlib
-    libXxf86misc
+    libxxf86misc
   ];
 
   patches = [
diff --git a/pkgs/development/libraries/allegro/5.nix b/pkgs/development/libraries/allegro/5.nix
index bb19e3322a40..49b12cb3223c 100644
--- a/pkgs/development/libraries/allegro/5.nix
+++ b/pkgs/development/libraries/allegro/5.nix
@@ -28,7 +28,7 @@
   libxpm,
   libxt,
   libxxf86dga,
-  libXxf86misc,
+  libxxf86misc,
   libXxf86vm,
   openal,
   physfs,
@@ -101,7 +101,7 @@ stdenv.mkDerivation rec {
     libxpm
     libxt
     libxxf86dga
-    libXxf86misc
+    libxxf86misc
     libXxf86vm
     xorgproto
   ]
diff --git a/pkgs/development/libraries/allegro/default.nix b/pkgs/development/libraries/allegro/default.nix
index f9afff90fa2d..cf4444d2bc47 100644
--- a/pkgs/development/libraries/allegro/default.nix
+++ b/pkgs/development/libraries/allegro/default.nix
@@ -16,7 +16,7 @@
   libpng,
   libvorbis,
   libxxf86dga,
-  libXxf86misc,
+  libxxf86misc,
   libXxf86vm,
   openal,
   libGLU,
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     libpng
     libvorbis
     libxxf86dga
-    libXxf86misc
+    libxxf86misc
     libXxf86vm
     openal
     libGLU
