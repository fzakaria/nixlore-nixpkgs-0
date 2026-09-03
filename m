From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minikube: 1.38.1 -> 1.39.0
Date: Thu, 03 Sep 2026 01:04:56 +0000
Message-ID: <559336.patch.85ae75026b79@nixpkgs.nixlore.dev>
In-Reply-To: <559336@nixpkgs.nixlore.dev>
References: <559336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559336/commits/85ae75026b794e08eb5853bf56a7e223d76ae13d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minikube/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/minikube/package.nix b/pkgs/by-name/mi/minikube/package.nix
index af3206d413a1..ab1a3a408e54 100644
--- a/pkgs/by-name/mi/minikube/package.nix
+++ b/pkgs/by-name/mi/minikube/package.nix
@@ -20,11 +20,11 @@
 
 buildGoModule (finalAttrs: {
   pname = "minikube";
-  version = "1.38.1";
+  version = "1.39.0";
 
   __structuredAttrs = true;
 
-  vendorHash = "sha256-Oy8cM/foZKC83PxqkJW+o8vVYJhszKxXs9l2eks7FN4=";
+  vendorHash = "sha256-9WtBgb1nBGuETWUZZsgJ4G+vN0MNDpZWk/S1+nVPwbE=";
 
   doCheck = false;
 
@@ -32,7 +32,7 @@ buildGoModule (finalAttrs: {
     owner = "kubernetes";
     repo = "minikube";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1unwbu2pJviHXukQKalJLgrkHpjf0sRR2nCm2gKv2VU=";
+    hash = "sha256-I/ZbbsX9BSTAEuBJ65iJ5vtoKxvNuxLY/FSXld1jBuc=";
   };
   postPatch = ''
     substituteInPlace Makefile \
