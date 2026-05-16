From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl3-mixer: 3.2.0 -> 3.2.2
Date: Sat, 16 May 2026 10:03:39 +0000
Message-ID: <520789.patch.7a7eb45c07c2@nixpkgs.nixlore.dev>
In-Reply-To: <520789@nixpkgs.nixlore.dev>
References: <520789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520789/commits/7a7eb45c07c22d5788ad56a7b3a3f54aed6f58be
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/libsdl-org/SDL_mixer/releases/tag/release-3.2.2
Diff: https://github.com/libsdl-org/SDL_mixer/compare/release-3.2.0...release-3.2.2

Contains bugfixes for BE systems, which i can't test.
---
 pkgs/by-name/sd/sdl3-mixer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/sdl3-mixer/package.nix b/pkgs/by-name/sd/sdl3-mixer/package.nix
index 4efbc0338649..1b17fd932e2a 100644
--- a/pkgs/by-name/sd/sdl3-mixer/package.nix
+++ b/pkgs/by-name/sd/sdl3-mixer/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sdl3-mixer";
-  version = "3.2.0";
+  version = "3.2.2";
   __structuredAttrs = true;
 
   outputs = [
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libsdl-org";
     repo = "SDL_mixer";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-+kOxmBX/zPCTq51F9ysSGsZdJSb21uM56U50mEgprbo=";
+    hash = "sha256-J4qyb5zeeDowile8p2qJzBWP0lnBR8nYSF0fuZUshiM=";
   };
 
   strictDeps = true;
