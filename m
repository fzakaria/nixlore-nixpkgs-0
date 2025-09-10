From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tennix: 1.3.1 -> 1.3.4
Date: Wed, 10 Sep 2025 13:05:06 +0000
Message-ID: <441765.patch.e001018a9faf@nixpkgs.nixlore.dev>
In-Reply-To: <441765@nixpkgs.nixlore.dev>
References: <441765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441765/commits/e001018a9faf2f477a3599b2fb5904c7d564fe89
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tennix/package.nix | 26 ++++++++++++++------------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/te/tennix/package.nix b/pkgs/by-name/te/tennix/package.nix
index ba66588faee3..c4afda044c87 100644
--- a/pkgs/by-name/te/tennix/package.nix
+++ b/pkgs/by-name/te/tennix/package.nix
@@ -3,34 +3,36 @@
   stdenv,
   fetchgit,
   which,
-  SDL,
-  SDL_mixer,
-  SDL_image,
-  SDL_ttf,
-  SDL_net,
+  SDL2,
+  SDL2_gfx,
+  SDL2_mixer,
+  SDL2_image,
+  SDL2_ttf,
+  SDL2_net,
   python3,
   gitUpdater,
 }:
 
 stdenv.mkDerivation rec {
   pname = "tennix";
-  version = "1.3.1";
+  version = "1.3.4";
 
   src = fetchgit {
     url = "git://repo.or.cz/tennix.git";
     tag = "tennix-${version}";
-    hash = "sha256-U5+S1jEeg+7gdM1++dln6ePTqxZu2Zt0oUrH3DIlkgk=";
+    hash = "sha256-siGfnpZPMYMTgYzaPVhNXEuA/OSWmEl891cLhvgGr7o=";
   };
 
   nativeBuildInputs = [ which ];
 
   buildInputs = [
     python3
-    SDL
-    SDL_mixer
-    SDL_image
-    SDL_ttf
-    SDL_net
+    SDL2
+    SDL2_gfx
+    SDL2_mixer
+    SDL2_image
+    SDL2_ttf
+    SDL2_net
   ];
 
   configurePhase = ''
