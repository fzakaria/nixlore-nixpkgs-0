From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minikube: 1.38.0 -> 1.38.1
Date: Thu, 19 Feb 2026 22:02:50 +0000
Message-ID: <492265.patch.08f514218805@nixpkgs.nixlore.dev>
In-Reply-To: <492265@nixpkgs.nixlore.dev>
References: <492265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492265/commits/08f5142188053f8d38c45df262b3da27cf7039a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minikube/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/minikube/package.nix b/pkgs/by-name/mi/minikube/package.nix
index 51da1879c8d4..1fcb9f03564f 100644
--- a/pkgs/by-name/mi/minikube/package.nix
+++ b/pkgs/by-name/mi/minikube/package.nix
@@ -15,9 +15,9 @@
 
 buildGoModule (finalAttrs: {
   pname = "minikube";
-  version = "1.38.0";
+  version = "1.38.1";
 
-  vendorHash = "sha256-Sm/c5NhoLyd7+GFpOw6wyZNqEnJyREHgZf33U7g1LuE=";
+  vendorHash = "sha256-Oy8cM/foZKC83PxqkJW+o8vVYJhszKxXs9l2eks7FN4=";
 
   doCheck = false;
 
@@ -25,7 +25,7 @@ buildGoModule (finalAttrs: {
     owner = "kubernetes";
     repo = "minikube";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-6kBygQ9agBcFJZxoiGb4KsPMz/jnZU54sGMWjF3mTuA=";
+    sha256 = "sha256-1unwbu2pJviHXukQKalJLgrkHpjf0sRR2nCm2gKv2VU=";
   };
   postPatch = ''
     substituteInPlace Makefile \
