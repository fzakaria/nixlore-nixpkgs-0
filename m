From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdogs-sdl: 2.4.0 -> 2.5.0
Date: Fri, 16 Oct 2026 15:32:14 +0000
Message-ID: <574879.patch.f31c48ffc899@nixpkgs.nixlore.dev>
In-Reply-To: <574879@nixpkgs.nixlore.dev>
References: <574879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574879/commits/f31c48ffc899a990a6aed377531f45bb1cd45b57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdogs-sdl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cd/cdogs-sdl/package.nix b/pkgs/by-name/cd/cdogs-sdl/package.nix
index b77311f90013..d7cc4847d294 100644
--- a/pkgs/by-name/cd/cdogs-sdl/package.nix
+++ b/pkgs/by-name/cd/cdogs-sdl/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cdogs-sdl";
-  version = "2.4.0";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     repo = "cdogs-sdl";
     owner = "cxong";
     tag = finalAttrs.version;
-    hash = "sha256-588bPis3n9BZnEywLmgouRgpiEvB+sKp6/xhUDhfddQ=";
+    hash = "sha256-1t8LiR5zg+Z9eeP1rS5kU3deMlbPB9+tBLziuFzlQ+Q=";
   };
 
   postPatch = ''
