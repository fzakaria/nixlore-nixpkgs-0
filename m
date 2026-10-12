From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] routino: 3.4.3 -> 3.4.4
Date: Mon, 12 Oct 2026 22:47:30 +0000
Message-ID: <573410.patch.f98f2b7563ba@nixpkgs.nixlore.dev>
In-Reply-To: <573410@nixpkgs.nixlore.dev>
References: <573410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573410/commits/f98f2b7563ba3f0721b901cb09cac88a93f8e98e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: http://routino.org/software/NEWS.txt
---
 pkgs/by-name/ro/routino/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ro/routino/package.nix b/pkgs/by-name/ro/routino/package.nix
index f237c5246024..39745a1503fa 100644
--- a/pkgs/by-name/ro/routino/package.nix
+++ b/pkgs/by-name/ro/routino/package.nix
@@ -3,18 +3,17 @@
   stdenv,
   fetchurl,
   fetchpatch,
-  perl,
   zlib,
   bzip2,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "routino";
-  version = "3.4.3";
+  version = "3.4.4";
 
   src = fetchurl {
     url = "https://routino.org/download/routino-${finalAttrs.version}.tgz";
-    hash = "sha256-TroGfTLJfKk4itbpfA9aPBDUiCk2ckDXjFE3XYzBHlQ=";
+    hash = "sha256-pwF/8EMT+k+1O5ld5Q/to56l54Z7tAo/nIhhh69wKDA=";
   };
 
   patchFlags = [ "-p0" ];
@@ -34,8 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
       --subst-var-by PREFIX $out
   '';
 
-  nativeBuildInputs = [ perl ];
-
   buildInputs = [
     zlib
     bzip2
