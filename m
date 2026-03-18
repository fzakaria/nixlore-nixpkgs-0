From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lzip: 1.25 -> 1.26
Date: Wed, 18 Mar 2026 06:25:16 +0000
Message-ID: <500937.patch.2a6cd31a1548@nixpkgs.nixlore.dev>
In-Reply-To: <500937@nixpkgs.nixlore.dev>
References: <500937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500937/commits/2a6cd31a1548bf1238ab3e8484139f95c654582f
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://lists.nongnu.org/archive/html/lzip-bug/2026-03/msg00005.html
---
 pkgs/by-name/lz/lzip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lz/lzip/package.nix b/pkgs/by-name/lz/lzip/package.nix
index a35a37e786c3..dcdd2addb2d5 100644
--- a/pkgs/by-name/lz/lzip/package.nix
+++ b/pkgs/by-name/lz/lzip/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lzip";
-  version = "1.25";
+  version = "1.26";
   outputs = [
     "out"
     "man"
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://savannah/lzip/lzip-${finalAttrs.version}.tar.gz";
-    hash = "sha256-CUGKbY+4P1ET9b2FbglwPfXTe64DCMZo0PNG49PwpW8=";
+    hash = "sha256-ZBzzCWFSXL47NAzIg0NsiFTp9QMvRZ9ETeR4K2IeZXI=";
   };
 
   patches = lib.optionals stdenv.hostPlatform.isMinGW [
