From: "olivia" <benmoreosm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srb2: remove nasm dependency
Date: Wed, 27 Aug 2025 09:46:50 +0000
Message-ID: <437464.patch.a89c09b17baa@nixpkgs.nixlore.dev>
In-Reply-To: <437464@nixpkgs.nixlore.dev>
References: <437464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437464/commits/a89c09b17baa6c53bb72f117ddde9642bca6f62e
X-GitHub-Login: aquifolly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

asm was removed in 2.2.12
---
 pkgs/by-name/sr/srb2/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/sr/srb2/package.nix b/pkgs/by-name/sr/srb2/package.nix
index 4d02b4addc95..855ad6be86bb 100644
--- a/pkgs/by-name/sr/srb2/package.nix
+++ b/pkgs/by-name/sr/srb2/package.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
   cmake,
   curl,
-  nasm,
   libopenmpt,
   miniupnpc,
   game-music-emu,
@@ -31,7 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    nasm
     makeWrapper
     copyDesktopItems
   ];
