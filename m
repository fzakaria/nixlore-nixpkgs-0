From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] SDL_image: fix homepage url
Date: Sun, 18 Oct 2026 09:29:52 +0000
Message-ID: <575541.patch.9d1bc336eb5e@nixpkgs.nixlore.dev>
In-Reply-To: <575541@nixpkgs.nixlore.dev>
References: <575541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575541/commits/9d1bc336eb5e3bd9c38fee22594b88dd047b5aae
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_mixer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/SDL_mixer/package.nix b/pkgs/by-name/sd/SDL_mixer/package.nix
index 541ff986e6d0..1c88d2922022 100644
--- a/pkgs/by-name/sd/SDL_mixer/package.nix
+++ b/pkgs/by-name/sd/SDL_mixer/package.nix
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "SDL multi-channel audio mixer library";
-    homepage = "http://www.libsdl.org/projects/SDL_mixer/";
+    homepage = "https://www.libsdl.org/projects/SDL_mixer/";
     pkgConfigModules = [ "SDL_mixer" ];
     teams = [ lib.teams.sdl ];
     license = lib.licenses.zlib;
