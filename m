From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twemoji-color-font-src: svgo from main package set instead of nodePackages alias
Date: Sun, 08 Mar 2026 18:52:16 +0000
Message-ID: <497988.patch.8ba3e73c4cca@nixpkgs.nixlore.dev>
In-Reply-To: <497988@nixpkgs.nixlore.dev>
References: <497988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497988/commits/8ba3e73c4cca80b5b79e13ef6c7ee0754f2fe093
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: 1f47317b58e9 ("twemoji-color-font-src: init at 15.1.0")
---
 pkgs/by-name/tw/twemoji-color-font-src/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tw/twemoji-color-font-src/package.nix b/pkgs/by-name/tw/twemoji-color-font-src/package.nix
index ff2d208fb6ba..d74a10e5d124 100644
--- a/pkgs/by-name/tw/twemoji-color-font-src/package.nix
+++ b/pkgs/by-name/tw/twemoji-color-font-src/package.nix
@@ -6,9 +6,9 @@
   twemoji-color-font,
   imagemagick,
   inkscape,
-  nodePackages,
   potrace,
   scfbuild,
+  svgo,
   which,
 }:
 
@@ -26,9 +26,9 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     imagemagick
     inkscape
-    nodePackages.svgo
     potrace
     scfbuild
+    svgo
     which
   ];
 
