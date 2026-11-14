From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftPackages.swift-crypto: 5.0.3 -> 5.1.1
Date: Sat, 14 Nov 2026 15:46:33 +0000
Message-ID: <588244.patch.e0c628addd11@nixpkgs.nixlore.dev>
In-Reply-To: <588244@nixpkgs.nixlore.dev>
References: <588244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588244/commits/e0c628addd11bf3ec12c13c31246bf23fc752906
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/by-name/sw/swift-crypto/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-crypto/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-crypto/package.nix
index 54cd51175a68..1de70899f050 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-crypto/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-crypto/package.nix
@@ -20,7 +20,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swift-crypto";
-  version = "5.0.3";
+  version = "5.1.1";
 
   outputs = [
     "out"
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "apple";
     repo = "swift-crypto";
     tag = finalAttrs.version;
-    hash = "sha256-572z0uIhOCmLTnQ/UI5tozzvTG0H2Vn4sA4hBCUF1q8=";
+    hash = "sha256-SQeC+RLgjjYmBY9cxk80to1lW7UxTM3/8Yz9ihkQFzY=";
   };
 
   patches = [
