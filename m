From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftPackages.swift-asn1: 1.7.3 -> 1.7.4
Date: Mon, 02 Nov 2026 23:23:42 +0000
Message-ID: <582461.patch.6e41834b92a1@nixpkgs.nixlore.dev>
In-Reply-To: <582461@nixpkgs.nixlore.dev>
References: <582461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582461/commits/6e41834b92a187487377d3203c22604ec6901849
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/by-name/sw/swift-asn1/package.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix
index 3ea0c9da51d9..a19fa43d0781 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix
@@ -11,7 +11,7 @@
 # Swift-ASN1 is a dependency of SwiftPM. It must be built with CMake to avoid dependency cycles.
 stdenv.mkDerivation (finalAttrs: {
   pname = "swift-asn1";
-  version = "1.7.3";
+  version = "1.7.4";
 
   outputs = [
     "out"
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "apple";
     repo = "swift-asn1";
     tag = finalAttrs.version;
-    hash = "sha256-Y4MWePdGwLH8wVs9oFnwUUD7YU+WhOnT2rLyxgENIT8=";
+    hash = "sha256-oCy/c6UXUgM/dLf054kvkOtVtUXMCdFDRJwWIfhdlGc=";
   };
 
   postPatch = ''
