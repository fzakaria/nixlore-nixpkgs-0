From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Xaw3d: drop imake
Date: Fri, 12 Sep 2025 16:21:00 +0000
Message-ID: <442407.patch.b13023b3b935@nixpkgs.nixlore.dev>
In-Reply-To: <442407@nixpkgs.nixlore.dev>
References: <442407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442407/commits/b13023b3b9354dd68e220b914335a23cb89b781a
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/Xaw3d/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/xa/Xaw3d/package.nix b/pkgs/by-name/xa/Xaw3d/package.nix
index 3f20b207094d..76b8eb880614 100644
--- a/pkgs/by-name/xa/Xaw3d/package.nix
+++ b/pkgs/by-name/xa/Xaw3d/package.nix
@@ -2,8 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  imake,
-  gccmakedep,
   bison,
   flex,
   pkg-config,
@@ -23,13 +21,10 @@ stdenv.mkDerivation rec {
     url = "https://www.x.org/releases/individual/lib/libXaw3d-${version}.tar.xz";
     sha256 = "sha256-pBw+NxNa1hax8ou95wACr788tZow3zQUH4KdMurchkY=";
   };
-  dontUseImakeConfigure = true;
   nativeBuildInputs = [
     pkg-config
     bison
     flex
-    imake
-    gccmakedep
   ];
   buildInputs = [
     libXext
