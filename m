From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apkscope: 0.9.2 -> 0.10.0
Date: Wed, 18 Nov 2026 09:25:26 +0000
Message-ID: <589843.patch.2f742d973263@nixpkgs.nixlore.dev>
In-Reply-To: <589843@nixpkgs.nixlore.dev>
References: <589843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589843/commits/2f742d97326383cbbe2f6b0cdb751c96ca2f65d7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/suffixing/apkscope/compare/v0.9.2...v0.10.0

Changelog: https://github.com/suffixing/apkscope/releases/tag/v0.10.0
---
 pkgs/by-name/ap/apkscope/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apkscope/package.nix b/pkgs/by-name/ap/apkscope/package.nix
index b5d7d5d01748..ff37d51acf0e 100644
--- a/pkgs/by-name/ap/apkscope/package.nix
+++ b/pkgs/by-name/ap/apkscope/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "apkscope";
-  version = "0.9.2";
+  version = "0.10.0";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "suffixing";
     repo = "apkscope";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mwVCiR9qn3rXmh4z/s199KO2v7uZL+Dr0rs88XmRV4o=";
+    hash = "sha256-QdxF7V33eJN8KtsvQhF5C4EAs+ZEuKz6uQIPqkZpqQw=";
   };
 
-  cargoHash = "sha256-mHpaRapaGzfXUUpAWdxt/9SimNEAq80vGYo7rcZRndE=";
+  cargoHash = "sha256-DwVcYu02yEvOCIi0c9w4k5eI71rU4W7RkU87SVaIr7A=";
 
   # The upstream vendor was generated on a non-Linux platform
   buildNoDefaultFeatures = true;
