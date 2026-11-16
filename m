From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvisio: 0.1.11 -> 0.1.12
Date: Mon, 16 Nov 2026 03:31:15 +0000
Message-ID: <588870.patch.6beccfdf4db7@nixpkgs.nixlore.dev>
In-Reply-To: <588870@nixpkgs.nixlore.dev>
References: <588870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588870/commits/6beccfdf4db7ddfc45fd04ccab4d61e2ebe58404
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvisio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libvisio/package.nix b/pkgs/by-name/li/libvisio/package.nix
index 21d1b873eb80..ff726bbfe6b8 100644
--- a/pkgs/by-name/li/libvisio/package.nix
+++ b/pkgs/by-name/li/libvisio/package.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libvisio";
-  version = "0.1.11";
+  version = "0.1.12";
 
   outputs = [
     "out"
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://dev-www.libreoffice.org/src/libvisio/libvisio-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Km79QLbZ28tw+6O+UxEjZogrqXtXFR3zaY36R4yNjdM=";
+    hash = "sha256-9Z+i47r5VHUlb+hOoKoSFPQ5QLrpRCT0AmstYzkz3wE=";
   };
 
   strictDeps = true;
