From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftPackages.swift-asn1: 1.7.5 -> 1.7.6
Date: Sun, 06 Dec 2026 11:27:28 +0000
Message-ID: <598286.patch.577ab860a6e6@nixpkgs.nixlore.dev>
In-Reply-To: <598286@nixpkgs.nixlore.dev>
References: <598286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598286/commits/577ab860a6e655a17a3dbf6ab623a176a96e44ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/by-name/sw/swift-asn1/package.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix
index 8888d02645b4..5366d58ebc1a 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix
@@ -18,7 +18,7 @@ in
 # Swift-ASN1 is a dependency of SwiftPM. It must be built with CMake to avoid dependency cycles.
 stdenv.mkDerivation (finalAttrs: {
   pname = "swift-asn1";
-  version = "1.7.5";
+  version = "1.7.6";
 
   outputs = [
     "out"
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "apple";
     repo = "swift-asn1";
     tag = finalAttrs.version;
-    hash = "sha256-zSCZMP7uJq4M1IuM+lzUmyXHtBQms2UoaeWIUgnbVLA=";
+    hash = "sha256-WFZ1NIHg1DCiAzOAySgTqdwqrwH8uw4cps0NR14uMu4=";
   };
 
   postPatch = ''
