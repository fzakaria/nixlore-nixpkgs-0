From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl_gamecontrollerdb: 0-unstable-2026-11-26 -> 0-unstable-2026-12-03
Date: Sun, 06 Dec 2026 22:46:06 +0000
Message-ID: <598491.patch.385aa0088d04@nixpkgs.nixlore.dev>
In-Reply-To: <598491@nixpkgs.nixlore.dev>
References: <598491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598491/commits/385aa0088d04344b647397545232248f56903e92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix b/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
index ff1b31f6b0f9..fabad6a71a30 100644
--- a/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
+++ b/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "sdl_gamecontrollerdb";
-  version = "0-unstable-2026-11-26";
+  version = "0-unstable-2026-12-03";
 
   src = fetchFromGitHub {
     owner = "mdqinc";
     repo = "SDL_GameControllerDB";
-    rev = "01af257a606ebec9b932f274129c383873bbda67";
-    hash = "sha256-WUymi+FbWytOIr4C1tzeS2HrfHmvqOMAfjF3tZmxOXc=";
+    rev = "7593c5fe37f730b9a0dba7f60e1cb2d22ee6e4de";
+    hash = "sha256-D9AS/pKpX8J+TN8GIpsGql3TL0chJqDSwg2yvQhaaXc=";
   };
 
   dontBuild = true;
