From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftPackages.swift-certificates: 1.19.4 -> 1.21.0
Date: Tue, 29 Sep 2026 05:31:21 +0000
Message-ID: <568115.patch.2d33ad328239@nixpkgs.nixlore.dev>
In-Reply-To: <568115@nixpkgs.nixlore.dev>
References: <568115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568115/commits/2d33ad3282398f1f332bca4bd7e47aab886935df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/by-name/sw/swift-certificates/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-certificates/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-certificates/package.nix
index 7ea70f784983..ebddcd2528ef 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-certificates/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-certificates/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swift-certificates";
-  version = "1.19.4";
+  version = "1.21.0";
 
   outputs = [
     "out"
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "apple";
     repo = "swift-certificates";
     tag = finalAttrs.version;
-    hash = "sha256-8I7/JAcGYrk22DymtlM2aiFXlQc3OijBAGL3DtoJWTE=";
+    hash = "sha256-SF9V1ZzfgSGIYuTcA2BBFpe5vqcApPK5wpZuZ1IJ9mw=";
   };
 
   postPatch = ''
