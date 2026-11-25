From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argocd: 3.6.2 -> 3.6.3
Date: Wed, 25 Nov 2026 08:50:17 +0000
Message-ID: <592934.patch.400ea135d5bf@nixpkgs.nixlore.dev>
In-Reply-To: <592934@nixpkgs.nixlore.dev>
References: <592934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592934/commits/400ea135d5bfb2a9506b49f1579ee8fbac1ca6ff
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/argoproj/argo-cd/compare/v3.6.2...v3.6.3
---
 pkgs/by-name/ar/argocd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
index 298641db23ce..b75dc81e09f3 100644
--- a/pkgs/by-name/ar/argocd/package.nix
+++ b/pkgs/by-name/ar/argocd/package.nix
@@ -13,13 +13,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "argocd";
-  version = "3.6.2";
+  version = "3.6.3";
 
   src = fetchFromGitHub {
     owner = "argoproj";
     repo = "argo-cd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-51NwteEDsCOHxvKnz1RoOdxmtMZfOl5TMHi0bC/Q4Dw=";
+    hash = "sha256-8N9iPNhZLc+q7m9R6avl3YSP5eWJ9qy6K1OzYG5lZ5I=";
   };
 
   ui = stdenv.mkDerivation (uiAttrs: {
@@ -55,7 +55,7 @@ buildGoModule (finalAttrs: {
   });
 
   proxyVendor = true; # darwin/linux hash mismatch
-  vendorHash = "sha256-2nkajSy6Lmy5b0Yf20NBOTe5VAlZQEYhK5b19/N/c84=";
+  vendorHash = "sha256-Iv5p9tijrk7u1AdLMajZG3+z0V9Ops4pdKZnas2xk78=";
 
   # Set target as ./cmd per cli-local
   # https://github.com/argoproj/argo-cd/blob/master/Makefile
