From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] zoom: remove seemignly unused `expat` dependency
Date: Sat, 23 May 2026 23:00:51 +0000
Message-ID: <523480.patch.da61b7c10ad5@nixpkgs.nixlore.dev>
In-Reply-To: <523480@nixpkgs.nixlore.dev>
References: <523480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523480/commits/da61b7c10ad506eb61c2da23e83ae9c54d506946
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zoom/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/zo/zoom/package.nix b/pkgs/by-name/zo/zoom/package.nix
index 7db0c9afc18f..a86bf60b077b 100644
--- a/pkgs/by-name/zo/zoom/package.nix
+++ b/pkgs/by-name/zo/zoom/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchurl,
   perl,
-  expat,
   fontconfig,
   freetype,
   libxrender,
@@ -29,7 +28,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    expat
     fontconfig
     freetype
     libice
