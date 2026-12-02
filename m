From: "Xenicle" <tony.cuny@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwig-studio6: 6.1.7 -> 6.1.10
Date: Wed, 02 Dec 2026 16:49:05 +0000
Message-ID: <596705.patch.155dc0bcdf91@nixpkgs.nixlore.dev>
In-Reply-To: <596705@nixpkgs.nixlore.dev>
References: <596705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596705/commits/155dc0bcdf912230a0b64444412661b8f9eb4ed2
X-GitHub-Login: xenicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwig-studio6/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bitwig-studio6/package.nix b/pkgs/by-name/bi/bitwig-studio6/package.nix
index bf34a356482f..78b478be07b7 100644
--- a/pkgs/by-name/bi/bitwig-studio6/package.nix
+++ b/pkgs/by-name/bi/bitwig-studio6/package.nix
@@ -39,12 +39,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bitwig-studio6";
-  version = "6.1.7";
+  version = "6.1.10";
 
   src = fetchurl {
     name = "bitwig-studio-${finalAttrs.version}.deb";
     url = "https://www.bitwig.com/dl/Bitwig%20Studio/${finalAttrs.version}/installer_linux";
-    hash = "sha256-wuqS79fO4w73tslFrNhVB5fYHlEzKpdhzAlFPg8R16s=";
+    hash = "sha256-nw9YWDZ4ZJWQmT2DFHFyi4zf6nDglYCinod3mzLrEOg=";
   };
 
   strictDeps = true;
