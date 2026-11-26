From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl_gamecontrollerdb: 0-unstable-2026-11-14 -> 0-unstable-2026-11-26
Date: Thu, 26 Nov 2026 20:42:52 +0000
Message-ID: <593828.patch.eaf712bd8dbf@nixpkgs.nixlore.dev>
In-Reply-To: <593828@nixpkgs.nixlore.dev>
References: <593828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593828/commits/eaf712bd8dbf592c550b7fd5d95d48a087b6c130
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix b/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
index 06ec347dfb03..ff1b31f6b0f9 100644
--- a/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
+++ b/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "sdl_gamecontrollerdb";
-  version = "0-unstable-2026-11-14";
+  version = "0-unstable-2026-11-26";
 
   src = fetchFromGitHub {
     owner = "mdqinc";
     repo = "SDL_GameControllerDB";
-    rev = "9d63598d49a62b19580fc63aed6cdf906be8e1d6";
-    hash = "sha256-INTgdEpiaL2GHY0TOwOGwVfWwt65vXgHya0ddLcBCLE=";
+    rev = "01af257a606ebec9b932f274129c383873bbda67";
+    hash = "sha256-WUymi+FbWytOIr4C1tzeS2HrfHmvqOMAfjF3tZmxOXc=";
   };
 
   dontBuild = true;
