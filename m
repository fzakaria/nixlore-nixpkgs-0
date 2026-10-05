From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] teeworlds: drop unused lua input
Date: Mon, 05 Oct 2026 05:57:06 +0000
Message-ID: <570393.patch.e0fe19fa51a5@nixpkgs.nixlore.dev>
In-Reply-To: <570393@nixpkgs.nixlore.dev>
References: <570393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570393/commits/e0fe19fa51a5c77d33415fd294a48f8a1321e75d
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teeworlds/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/te/teeworlds/package.nix b/pkgs/by-name/te/teeworlds/package.nix
index 6808477dbf63..d36a738c125d 100644
--- a/pkgs/by-name/te/teeworlds/package.nix
+++ b/pkgs/by-name/te/teeworlds/package.nix
@@ -10,7 +10,6 @@
   libx11,
   libGLU,
   SDL2,
-  lua5_3,
   zlib,
   freetype,
   wavpack,
@@ -78,7 +77,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     python3
-    lua5_3
     zlib
     wavpack
   ]
