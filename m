From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftPackages.swift-asn1: 1.7.4 -> 1.7.5
Date: Sun, 29 Nov 2026 01:11:00 +0000
Message-ID: <594825.patch.691eec68bc4d@nixpkgs.nixlore.dev>
In-Reply-To: <594825@nixpkgs.nixlore.dev>
References: <594825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594825/commits/691eec68bc4d7644df187bf9ab9ddf481ddf335f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 999464c8ee0185f713256fa44bbadf00fd1a7adf)
---
 .../compilers/swift/by-name/sw/swift-asn1/package.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix
index 39b4d5aa5d0f..8888d02645b4 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix
@@ -18,7 +18,7 @@ in
 # Swift-ASN1 is a dependency of SwiftPM. It must be built with CMake to avoid dependency cycles.
 stdenv.mkDerivation (finalAttrs: {
   pname = "swift-asn1";
-  version = "1.7.4";
+  version = "1.7.5";
 
   outputs = [
     "out"
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "apple";
     repo = "swift-asn1";
     tag = finalAttrs.version;
-    hash = "sha256-oCy/c6UXUgM/dLf054kvkOtVtUXMCdFDRJwWIfhdlGc=";
+    hash = "sha256-zSCZMP7uJq4M1IuM+lzUmyXHtBQms2UoaeWIUgnbVLA=";
   };
 
   postPatch = ''
