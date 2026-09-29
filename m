From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftPackages.swift-crypto: 4.5.1 -> 5.0.3
Date: Tue, 29 Sep 2026 04:29:26 +0000
Message-ID: <568109.patch.b0871e31c952@nixpkgs.nixlore.dev>
In-Reply-To: <568109@nixpkgs.nixlore.dev>
References: <568109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568109/commits/b0871e31c952250bda967b5f247918af46aaa406
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/by-name/sw/swift-crypto/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-crypto/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-crypto/package.nix
index 40478e348535..24d87ecbb4ee 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-crypto/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-crypto/package.nix
@@ -15,7 +15,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swift-crypto";
-  version = "4.5.1";
+  version = "5.0.3";
 
   outputs = [
     "out"
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "apple";
     repo = "swift-crypto";
     tag = finalAttrs.version;
-    hash = "sha256-RLZmCrRmu6ZYre+VT4YzxpM8LgM7lLCbcMD/CVPiRTg=";
+    hash = "sha256-572z0uIhOCmLTnQ/UI5tozzvTG0H2Vn4sA4hBCUF1q8=";
   };
 
   patches = [
