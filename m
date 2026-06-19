From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl_gamecontrollerdb: 0-unstable-2026-06-07 -> 0-unstable-2026-06-12
Date: Fri, 19 Jun 2026 00:38:50 +0000
Message-ID: <533152.patch.611460333e4b@nixpkgs.nixlore.dev>
In-Reply-To: <533152@nixpkgs.nixlore.dev>
References: <533152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533152/commits/611460333e4b372b782dc9c3e77e3fe2662e3fc4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 97bbf5d76ec54cb2bd494e62ba3216be84998c1f)
---
 pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix b/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
index 815d1f762ff6..a0e88a3b31dd 100644
--- a/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
+++ b/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "sdl_gamecontrollerdb";
-  version = "0-unstable-2026-06-07";
+  version = "0-unstable-2026-06-12";
 
   src = fetchFromGitHub {
     owner = "mdqinc";
     repo = "SDL_GameControllerDB";
-    rev = "0499a01224c056cb915e9fcc1bac37aedbf2253c";
-    hash = "sha256-DQUg/53TVECZFHEFDfJSI8c3kKQdpNS6ivjzStMuUcc=";
+    rev = "998d5b08b5b33bdf3a63b2ef8f2ac4ccc664e2f6";
+    hash = "sha256-OdamCeHnPH0zc5Uac6KMpltIIEQMAfQwcopzg5ytUy8=";
   };
 
   dontBuild = true;
