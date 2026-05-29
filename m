From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL_net: 1.2.8-unstable-2026-03-17 -> 1.2.8-unstable-2026-05-27
Date: Fri, 29 May 2026 21:08:35 +0000
Message-ID: <525706.patch.6038b92f4ee6@nixpkgs.nixlore.dev>
In-Reply-To: <525706@nixpkgs.nixlore.dev>
References: <525706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525706/commits/6038b92f4ee66d9e4374360f7dda75c64bde92ea
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 375ccaac58d48967b40c290a2cc569b2079f940d)
---
 pkgs/by-name/sd/SDL_net/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/SDL_net/package.nix b/pkgs/by-name/sd/SDL_net/package.nix
index bab41eca2a78..5289892842e1 100644
--- a/pkgs/by-name/sd/SDL_net/package.nix
+++ b/pkgs/by-name/sd/SDL_net/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "SDL_net";
-  version = "1.2.8-unstable-2026-03-17";
+  version = "1.2.8-unstable-2026-05-27";
 
   src = fetchFromGitHub {
     owner = "libsdl-org";
     repo = "SDL_net";
-    rev = "cd5a2ebdea1a15b27f503cc7ffdcaf056d047b73";
-    hash = "sha256-z3bJYf3PzS0ydoeL0Ay0HOZ9ImKZMyLbVZhD+u5BD6w=";
+    rev = "8363cd02baf1b65c287691bdd22c3dc87da9759d";
+    hash = "sha256-sAZ9I7jOo33Btitcl8mn4R7fYn2W8GWPttXELeEq7h4=";
   };
 
   nativeBuildInputs = [
