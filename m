From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL_mixer: 1.2.12-unstable-2026-10-17 -> 1.2.12-unstable-2026-10-28
Date: Thu, 05 Nov 2026 14:57:58 +0000
Message-ID: <583652.patch.6ddaefeaaf83@nixpkgs.nixlore.dev>
In-Reply-To: <583652@nixpkgs.nixlore.dev>
References: <583652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583652/commits/6ddaefeaaf832ada59d0c8560d223ee6c397d3a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_mixer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/SDL_mixer/package.nix b/pkgs/by-name/sd/SDL_mixer/package.nix
index cbe0682c40d7..f4475960eea4 100644
--- a/pkgs/by-name/sd/SDL_mixer/package.nix
+++ b/pkgs/by-name/sd/SDL_mixer/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "SDL_mixer";
-  version = "1.2.12-unstable-2026-10-17";
+  version = "1.2.12-unstable-2026-10-28";
 
   # word of caution: while there is a somewhat maintained SDL-1.2 branch on
   # https://github.com/libsdl-org/SDL_mixer, it switches from smpeg to mpg123 which
@@ -31,8 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "libsdl-org";
     repo = "SDL_mixer";
-    rev = "d0ced428604ee4e645e5a8813b3022cd20519d72";
-    hash = "sha256-ZnRxuZIVWLOYRJJmY8cO4FD+BONORd8Wpk3vpFmYquc=";
+    rev = "16407659fd7a3af53171d6561fd7681593591509";
+    hash = "sha256-tCLnmUyn74wYcB2bRlz6Q3gXTG2uh3HIEgptJiU84BM=";
   };
 
   # Upstream does an okay job bumping these vendor dependencies, and we don't use them in nix anyways.
