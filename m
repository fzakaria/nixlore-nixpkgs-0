From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl_gamecontrollerdb: 0-unstable-2026-10-19 -> 0-unstable-2026-11-02
Date: Tue, 03 Nov 2026 10:32:12 +0000
Message-ID: <582629.patch.dc73efdaaa46@nixpkgs.nixlore.dev>
In-Reply-To: <582629@nixpkgs.nixlore.dev>
References: <582629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582629/commits/dc73efdaaa463ad2e312841bcd76c43d5de6b7e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix b/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
index 264d037a4f9e..530e4ae0972e 100644
--- a/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
+++ b/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "sdl_gamecontrollerdb";
-  version = "0-unstable-2026-10-19";
+  version = "0-unstable-2026-11-02";
 
   src = fetchFromGitHub {
     owner = "mdqinc";
     repo = "SDL_GameControllerDB";
-    rev = "ff333823a85ae896e73f4c53670932cf0f728adb";
-    hash = "sha256-FtbU1N1sqyO+tVQ1LyxkLRZSDBCHKlC1fxj/24xZAtk=";
+    rev = "07af1d50187e94c861c9f9f5d8a55b148f11306b";
+    hash = "sha256-zvT8MFRGxC8Q3yMONUBIVhpMSbV/dTtiA5UhVBab3bc=";
   };
 
   dontBuild = true;
