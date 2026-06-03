From: "jujb233" <jujb233@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl3-mixer: 3.2.2 -> 3.2.4
Date: Wed, 03 Jun 2026 15:48:08 +0000
Message-ID: <527638.patch.2cbfd1eab4f0@nixpkgs.nixlore.dev>
In-Reply-To: <527638@nixpkgs.nixlore.dev>
References: <527638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527638/commits/2cbfd1eab4f02d4ec5ceff671524d379e60e58d2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 66e58d1578adb61a2bb2694c26497fa069e4e9b9)
---
 pkgs/by-name/sd/sdl3-mixer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/sdl3-mixer/package.nix b/pkgs/by-name/sd/sdl3-mixer/package.nix
index 1b17fd932e2a..ab8fcdb6f393 100644
--- a/pkgs/by-name/sd/sdl3-mixer/package.nix
+++ b/pkgs/by-name/sd/sdl3-mixer/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sdl3-mixer";
-  version = "3.2.2";
+  version = "3.2.4";
   __structuredAttrs = true;
 
   outputs = [
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libsdl-org";
     repo = "SDL_mixer";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-J4qyb5zeeDowile8p2qJzBWP0lnBR8nYSF0fuZUshiM=";
+    hash = "sha256-mPk6xU1/GkBtWgF8S9ttha7/PNxcBEiSxpzo6ARLC9I=";
   };
 
   strictDeps = true;
