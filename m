From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bftools: 6.3.0 -> 7.3.0
Date: Sun, 21 Dec 2025 12:20:54 +0000
Message-ID: <472944.patch.2ad807559b81@nixpkgs.nixlore.dev>
In-Reply-To: <472944@nixpkgs.nixlore.dev>
References: <472944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472944/commits/2ad807559b810e41ae552955b5936a6c05ad2329
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bf/bftools/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bf/bftools/package.nix b/pkgs/by-name/bf/bftools/package.nix
index 9877c511df02..09ff0514e32b 100644
--- a/pkgs/by-name/bf/bftools/package.nix
+++ b/pkgs/by-name/bf/bftools/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "bftools";
-  version = "6.3.0";
+  version = "7.3.0";
 
   src = fetchzip {
     url = "http://downloads.openmicroscopy.org/bio-formats/${version}/artifacts/bftools.zip";
-    sha256 = "02nvvmpfglpah1ihd08aw65g1794w588c988cdar1hfl4s80qwhb";
+    hash = "sha256-EQ7P07d53e6Q/9Wt2Pa1h0TfuYblOZeByGW30oE3i6M=";
   };
 
   installPhase = ''
@@ -39,6 +39,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Bundle of scripts for using Bio-Formats on the command line with bioformats_package.jar already included";
+    mainProgram = "showinf";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.gpl2;
     platforms = lib.platforms.all;
