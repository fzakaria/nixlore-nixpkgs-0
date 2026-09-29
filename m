From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftPackages.swift-asn1: 1.7.1 -> 1.7.3
Date: Tue, 29 Sep 2026 04:30:44 +0000
Message-ID: <568110.patch.1a6158f2fe41@nixpkgs.nixlore.dev>
In-Reply-To: <568110@nixpkgs.nixlore.dev>
References: <568110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568110/commits/1a6158f2fe41fa6f9f6664e0aee108b6701e2898
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/by-name/sw/swift-asn1/package.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix
index eddec9f79f3c..3ea0c9da51d9 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix
@@ -11,7 +11,7 @@
 # Swift-ASN1 is a dependency of SwiftPM. It must be built with CMake to avoid dependency cycles.
 stdenv.mkDerivation (finalAttrs: {
   pname = "swift-asn1";
-  version = "1.7.1";
+  version = "1.7.3";
 
   outputs = [
     "out"
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "apple";
     repo = "swift-asn1";
     tag = finalAttrs.version;
-    hash = "sha256-hikWOlKKW0VplBuDgrt/Xyao3gsDS5IkxsMfbITHT2I=";
+    hash = "sha256-Y4MWePdGwLH8wVs9oFnwUUD7YU+WhOnT2rLyxgENIT8=";
   };
 
   postPatch = ''
