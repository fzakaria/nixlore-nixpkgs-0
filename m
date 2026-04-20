From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/31] binwalk: switch to `_7zz`
Date: Mon, 20 Apr 2026 18:54:18 +0000
Message-ID: <511832.patch.26351c1f77e3@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/26351c1f77e34328fcebc05e717f2d29458a9c57
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/binwalk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/binwalk/package.nix b/pkgs/by-name/bi/binwalk/package.nix
index 03dce12fdf09..c16e3bd9624a 100644
--- a/pkgs/by-name/bi/binwalk/package.nix
+++ b/pkgs/by-name/bi/binwalk/package.nix
@@ -33,7 +33,7 @@
   xz,
   zlib,
   zstd,
-  p7zip,
+  _7zz,
   makeBinaryWrapper,
 }:
 
@@ -101,7 +101,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wrapProgram $out/bin/binwalk --suffix PATH : ${
       lib.makeBinPath (
         [
-          p7zip
+          _7zz
           cabextract
           dmg2img
           dumpifs
