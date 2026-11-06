From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highlight: 4.21 -> 4.22
Date: Fri, 06 Nov 2026 04:26:11 +0000
Message-ID: <583863.patch.e9363c4ec5ca@nixpkgs.nixlore.dev>
In-Reply-To: <583863@nixpkgs.nixlore.dev>
References: <583863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583863/commits/e9363c4ec5ca57c7fef2aaaa7d40c8cdb6de8fd2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highlight/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/highlight/package.nix b/pkgs/by-name/hi/highlight/package.nix
index efc5d403670a..70f4b9658470 100644
--- a/pkgs/by-name/hi/highlight/package.nix
+++ b/pkgs/by-name/hi/highlight/package.nix
@@ -16,7 +16,7 @@ let
   lua = lua5_2_compat;
   self = stdenv.mkDerivation (finalAttrs: {
     pname = "highlight";
-    version = "4.21";
+    version = "4.22";
 
     strictDeps = true;
     __structuredAttrs = true;
@@ -25,7 +25,7 @@ let
       owner = "saalen";
       repo = "highlight";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-lIfaiVM6M6RN4DeTGTdASNavFljyDRpts3a+N6I2gJY=";
+      hash = "sha256-tfWCQVebU54dZsnfiU92oBHgwS0l2npY6+EyuIiINAM=";
     };
 
     enableParallelBuilding = true;
