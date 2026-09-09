From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl_gamecontrollerdb: 0-unstable-2026-08-29 -> 0-unstable-2026-09-07
Date: Wed, 09 Sep 2026 01:49:56 +0000
Message-ID: <561481.patch.da0a5db95cb7@nixpkgs.nixlore.dev>
In-Reply-To: <561481@nixpkgs.nixlore.dev>
References: <561481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561481/commits/da0a5db95cb71a67f896a74f3ad12adcf1d9c182
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix b/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
index ab1f60cf6380..b5a35b81059c 100644
--- a/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
+++ b/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "sdl_gamecontrollerdb";
-  version = "0-unstable-2026-08-29";
+  version = "0-unstable-2026-09-07";
 
   src = fetchFromGitHub {
     owner = "mdqinc";
     repo = "SDL_GameControllerDB";
-    rev = "6370d132fa1eafb78c6479d05f8e5dcf056308bc";
-    hash = "sha256-+ncmYkHXLBnUKy7l0SOsywQoa5Y9AunxNdkOt/komQE=";
+    rev = "28a856f2b92da8891b161acd0abd64fbf4445d97";
+    hash = "sha256-VTd6geH5dD1BJkQyv5rEHz3n2BhafTX9uJaxvJaVKfk=";
   };
 
   dontBuild = true;
