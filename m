From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL_image: 1.2.12-unstable-2026-04-03 -> 1.2.12-unstable-2026-04-29
Date: Thu, 30 Apr 2026 14:51:37 +0000
Message-ID: <515089.patch.3a740d661794@nixpkgs.nixlore.dev>
In-Reply-To: <515089@nixpkgs.nixlore.dev>
References: <515089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515089/commits/3a740d661794fdd388f49c40f0234beda6421711
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_image/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/SDL_image/package.nix b/pkgs/by-name/sd/SDL_image/package.nix
index a40b4b9f392e..62ed2a1ecd73 100644
--- a/pkgs/by-name/sd/SDL_image/package.nix
+++ b/pkgs/by-name/sd/SDL_image/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "SDL_image";
-  version = "1.2.12-unstable-2026-04-03";
+  version = "1.2.12-unstable-2026-04-29";
 
   src = fetchFromGitHub {
     owner = "libsdl-org";
     repo = "SDL_image";
-    rev = "678ac6a4c6021853485050926f45db08ba6aec48";
-    hash = "sha256-kK8EPDW8jkdOiDrOxK9MmrtA5varUzbj1/arLwjkUIs=";
+    rev = "5e690c3ff429025386837c4ff38e1761cd5e1d72";
+    hash = "sha256-BZz35PPW3UXfSyQEbYzpLD2HIZ+hCmDNVvvRypmecQY=";
   };
 
   configureFlags = [
