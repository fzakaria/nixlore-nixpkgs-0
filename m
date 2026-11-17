From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] minikube: 1.38.1 -> 1.39.0
Date: Tue, 17 Nov 2026 15:22:52 +0000
Message-ID: <589555.patch.327a2b2a24cb@nixpkgs.nixlore.dev>
In-Reply-To: <589555@nixpkgs.nixlore.dev>
References: <589555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589555/commits/327a2b2a24cb580d17ef7a6fff894d930ca860cf
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minikube/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/minikube/package.nix b/pkgs/by-name/mi/minikube/package.nix
index 89e523b15750..348e6604cb95 100644
--- a/pkgs/by-name/mi/minikube/package.nix
+++ b/pkgs/by-name/mi/minikube/package.nix
@@ -21,11 +21,11 @@
 
 buildGoModule (finalAttrs: {
   pname = "minikube";
-  version = "1.38.1";
+  version = "1.39.0";
 
   __structuredAttrs = true;
 
-  vendorHash = "sha256-Oy8cM/foZKC83PxqkJW+o8vVYJhszKxXs9l2eks7FN4=";
+  vendorHash = "sha256-9WtBgb1nBGuETWUZZsgJ4G+vN0MNDpZWk/S1+nVPwbE=";
 
   doCheck = false;
 
@@ -33,7 +33,7 @@ buildGoModule (finalAttrs: {
     owner = "kubernetes";
     repo = "minikube";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1unwbu2pJviHXukQKalJLgrkHpjf0sRR2nCm2gKv2VU=";
+    hash = "sha256-I/ZbbsX9BSTAEuBJ65iJ5vtoKxvNuxLY/FSXld1jBuc=";
   };
   postPatch = ''
     substituteInPlace Makefile \
