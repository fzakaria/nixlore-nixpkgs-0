From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL_mixer: 1.2.12-unstable-2026-10-10 -> 1.2.12-unstable-2026-10-17
Date: Sat, 24 Oct 2026 21:41:39 +0000
Message-ID: <578521.patch.1c9a2b8366db@nixpkgs.nixlore.dev>
In-Reply-To: <578521@nixpkgs.nixlore.dev>
References: <578521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578521/commits/1c9a2b8366dbf3e597d5c6c62ecee614695cb205
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_mixer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/SDL_mixer/package.nix b/pkgs/by-name/sd/SDL_mixer/package.nix
index ed34bc2ad5ce..cbe0682c40d7 100644
--- a/pkgs/by-name/sd/SDL_mixer/package.nix
+++ b/pkgs/by-name/sd/SDL_mixer/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "SDL_mixer";
-  version = "1.2.12-unstable-2026-10-10";
+  version = "1.2.12-unstable-2026-10-17";
 
   # word of caution: while there is a somewhat maintained SDL-1.2 branch on
   # https://github.com/libsdl-org/SDL_mixer, it switches from smpeg to mpg123 which
@@ -31,8 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "libsdl-org";
     repo = "SDL_mixer";
-    rev = "4936c70895f464e68941fc9dbf097bfb4579475a";
-    hash = "sha256-d0hkBnZw+sm7v5zXztGwZXkeJYmKFVUtouORc4FqSHg=";
+    rev = "d0ced428604ee4e645e5a8813b3022cd20519d72";
+    hash = "sha256-ZnRxuZIVWLOYRJJmY8cO4FD+BONORd8Wpk3vpFmYquc=";
   };
 
   # Upstream does an okay job bumping these vendor dependencies, and we don't use them in nix anyways.
