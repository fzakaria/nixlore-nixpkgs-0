From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argocd: 3.5.6 -> 3.6.2
Date: Thu, 19 Nov 2026 09:32:43 +0000
Message-ID: <590301.patch.b46294755d86@nixpkgs.nixlore.dev>
In-Reply-To: <590301@nixpkgs.nixlore.dev>
References: <590301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590301/commits/b46294755d867931a80f94af2598ad766c22e172
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argocd/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
index b9b480946b97..298641db23ce 100644
--- a/pkgs/by-name/ar/argocd/package.nix
+++ b/pkgs/by-name/ar/argocd/package.nix
@@ -13,13 +13,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "argocd";
-  version = "3.5.6";
+  version = "3.6.2";
 
   src = fetchFromGitHub {
     owner = "argoproj";
     repo = "argo-cd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Gv/7K3eU80ncOyHq/OPKneQTOVcsuYkJ2F9YiqNOdEU=";
+    hash = "sha256-51NwteEDsCOHxvKnz1RoOdxmtMZfOl5TMHi0bC/Q4Dw=";
   };
 
   ui = stdenv.mkDerivation (uiAttrs: {
@@ -31,7 +31,7 @@ buildGoModule (finalAttrs: {
       inherit (uiAttrs) pname version src;
       pnpm = pnpm_10;
       fetcherVersion = 4;
-      hash = "sha256-WO0wDFGESRaWVbiXkHm6oX1CNAvYiScL60Vta4/FVAI=";
+      hash = "sha256-hJg+wMbQLn/IdY+c5TfLeZ6PsoVYpMD2WKRKd+ZjGDg=";
     };
 
     nativeBuildInputs = [
@@ -55,7 +55,7 @@ buildGoModule (finalAttrs: {
   });
 
   proxyVendor = true; # darwin/linux hash mismatch
-  vendorHash = "sha256-RxBSSnCBcFEXP5iZo6nr5FihOIJH4dYB2bMHbvqANQc=";
+  vendorHash = "sha256-2nkajSy6Lmy5b0Yf20NBOTe5VAlZQEYhK5b19/N/c84=";
 
   # Set target as ./cmd per cli-local
   # https://github.com/argoproj/argo-cd/blob/master/Makefile
