From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl_gamecontrollerdb: 0-unstable-2025-08-05 -> 0-unstable-2025-08-17
Date: Mon, 18 Aug 2025 16:02:34 +0000
Message-ID: <434754.patch.d2f58ec91884@nixpkgs.nixlore.dev>
In-Reply-To: <434754@nixpkgs.nixlore.dev>
References: <434754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434754/commits/d2f58ec9188454c7c688dc067585eeb3337347bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix b/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
index c728e8280163..17964243d17d 100644
--- a/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
+++ b/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "sdl_gamecontrollerdb";
-  version = "0-unstable-2025-08-05";
+  version = "0-unstable-2025-08-17";
 
   src = fetchFromGitHub {
     owner = "mdqinc";
     repo = "SDL_GameControllerDB";
-    rev = "7543fc8af09232396f7d57e19c2342965c53e94f";
-    hash = "sha256-y5QyrgT/ipal36jTJurvXMac6uRMt3XOg3Sm6SLe0sk=";
+    rev = "481a5acb7b3211d6b0c45a7b7fc5f59ac1bc62d8";
+    hash = "sha256-DEHHd4E5eOJ0AvOOZFPxxcfFKtSJzCFzIG5+J60VHHs=";
   };
 
   dontBuild = true;
