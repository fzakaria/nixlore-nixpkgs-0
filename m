From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cook-cli: 0.41.1 -> 0.42.0
Date: Sun, 06 Dec 2026 10:31:42 +0000
Message-ID: <598273.patch.24058a75475e@nixpkgs.nixlore.dev>
In-Reply-To: <598273@nixpkgs.nixlore.dev>
References: <598273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598273/commits/24058a75475ebfbfe7d75ae6c5b6588be5186d6e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cook-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/cook-cli/package.nix b/pkgs/by-name/co/cook-cli/package.nix
index e5e8b28b6a09..c7038e02b8f9 100644
--- a/pkgs/by-name/co/cook-cli/package.nix
+++ b/pkgs/by-name/co/cook-cli/package.nix
@@ -12,16 +12,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cook-cli";
-  version = "0.41.1";
+  version = "0.42.0";
 
   src = fetchFromGitHub {
     owner = "cooklang";
     repo = "cookcli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-sTr6YBgxxgl7tFKQEUM40Ov7/dehBVQPGxZhNZDu63I=";
+    hash = "sha256-iY3CPzRPbIMzx/MmDr05ctCsbvmoFd1WitWb596KKTA=";
   };
 
-  cargoHash = "sha256-irIwfPFDklss9t45/CV9SrDbxhIxj1x9sFyiPmdBWkg=";
+  cargoHash = "sha256-ZEFBZM1n4Glyl/0rvqzeCneYWBKNKe+V3hmNgtIkH/k=";
 
   # Build without the self-updating feature
   buildNoDefaultFeatures = true;
@@ -48,7 +48,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-epKELLGq4bq1+hWXWksR+G79WbvvMi4ylnjrrakVrYI=";
+    hash = "sha256-vzhz+KeTtH+0x03+7jWUGRqTIiI6oLHMxdNodZRlS34=";
   };
 
   preBuild = ''
