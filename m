From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL2_image: 2.8.8 -> 2.8.12
Date: Sat, 16 May 2026 10:04:06 +0000
Message-ID: <520790.patch.91991c19c73b@nixpkgs.nixlore.dev>
In-Reply-To: <520790@nixpkgs.nixlore.dev>
References: <520790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520790/commits/91991c19c73b70c5b27aa2f4eceaa55e3004d215
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
https://github.com/libsdl-org/SDL_image/releases/tag/release-2.8.12
https://github.com/libsdl-org/SDL_image/releases/tag/release-2.8.10

Diff: https://github.com/libsdl-org/SDL_image/compare/release-2.8.8...release-2.8.12

- Fixed out of bounds read in XCF image loader (CVE-2026-35444)
- Fixed memory overflow with corrupt LBM image
- Fixed crash when decoding an invalid XCF image
- Fixed out of bound read in GIF decoder
---
 pkgs/by-name/sd/SDL2_image/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/SDL2_image/package.nix b/pkgs/by-name/sd/SDL2_image/package.nix
index 4b60b11eecc4..401f1191aeff 100644
--- a/pkgs/by-name/sd/SDL2_image/package.nix
+++ b/pkgs/by-name/sd/SDL2_image/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "SDL2_image";
-  version = "2.8.8";
+  version = "2.8.12";
 
   src = fetchurl {
     url = "https://www.libsdl.org/projects/SDL_image/release/SDL2_image-${finalAttrs.version}.tar.gz";
-    hash = "sha256-IhO1b9r/IiDQ44yOQgy+GoPIc3QZDLqMcK8hVgl84wo=";
+    hash = "sha256-OT9e+1BTbsE8pPSv+2nMmWbTw/lp5sXnAfrd+fl4U4E=";
   };
 
   nativeBuildInputs = [
