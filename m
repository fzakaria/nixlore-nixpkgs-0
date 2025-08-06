From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freerdp: add sdl3 dependencies
Date: Wed, 06 Aug 2025 14:38:03 +0000
Message-ID: <431471.patch.86a6f295c725@nixpkgs.nixlore.dev>
In-Reply-To: <431471@nixpkgs.nixlore.dev>
References: <431471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431471/commits/86a6f295c72584d2e03fea661e26ed1f3d682e2d
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows sdl3-freerdp to be built.
---
 pkgs/by-name/fr/freerdp/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index e8a60ea8b340..99eea06192de 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -46,6 +46,8 @@
   SDL2,
   SDL2_ttf,
   SDL2_image,
+  sdl3,
+  sdl3-ttf,
   systemd,
   libjpeg_turbo,
   libkrb5,
@@ -137,6 +139,8 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
     SDL2_ttf
     SDL2_image
+    sdl3
+    sdl3-ttf
     uriparser
     zlib
   ]
