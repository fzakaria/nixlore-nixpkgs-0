From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] SDL_mixer: 1.2.12-unstable-2026-10-28 -> 1.2.12-unstable-2026-11-29
Date: Wed, 09 Dec 2026 16:42:57 +0000
Message-ID: <599916.patch.0551324e6ef5@nixpkgs.nixlore.dev>
In-Reply-To: <599916@nixpkgs.nixlore.dev>
References: <599916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599916/commits/0551324e6ef54ebeec1fd24a223c68bdf969f5db
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_mixer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/SDL_mixer/package.nix b/pkgs/by-name/sd/SDL_mixer/package.nix
index f4475960eea4..71c602e78702 100644
--- a/pkgs/by-name/sd/SDL_mixer/package.nix
+++ b/pkgs/by-name/sd/SDL_mixer/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "SDL_mixer";
-  version = "1.2.12-unstable-2026-10-28";
+  version = "1.2.12-unstable-2026-11-29";
 
   # word of caution: while there is a somewhat maintained SDL-1.2 branch on
   # https://github.com/libsdl-org/SDL_mixer, it switches from smpeg to mpg123 which
@@ -31,8 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "libsdl-org";
     repo = "SDL_mixer";
-    rev = "16407659fd7a3af53171d6561fd7681593591509";
-    hash = "sha256-tCLnmUyn74wYcB2bRlz6Q3gXTG2uh3HIEgptJiU84BM=";
+    rev = "f80faaf047ed51e61f9727b7dcc19048f94743d5";
+    hash = "sha256-qauDHwbStaOoIa+2MP+qwmGtjIY7yef6YYOHxjR5kDQ=";
   };
 
   # Upstream does an okay job bumping these vendor dependencies, and we don't use them in nix anyways.
