From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ifcopenshell: 0.9.0 -> 0.9.0post1
Date: Sat, 28 Nov 2026 03:40:38 +0000
Message-ID: <594444.patch.0ff3b9868dd5@nixpkgs.nixlore.dev>
In-Reply-To: <594444@nixpkgs.nixlore.dev>
References: <594444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594444/commits/0ff3b9868dd5105e8dc02be427bbdfe3f9faf05f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/if/ifcopenshell/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/if/ifcopenshell/package.nix b/pkgs/by-name/if/ifcopenshell/package.nix
index 800564ba671c..81f9af8d8d45 100644
--- a/pkgs/by-name/if/ifcopenshell/package.nix
+++ b/pkgs/by-name/if/ifcopenshell/package.nix
@@ -29,7 +29,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ifcopenshell";
-  version = "0.9.0";
+  version = "0.9.0post1";
   pyproject = false;
 
   src = fetchFromGitHub {
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Be careful when using this derivation to build other tools from ifcopenshell org ;-)
     tag = "ifcconvert-${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-7mFALSXX5Cgf3+tmQd5nYpS4u4zd6z2A2/L7LTXo1iM=";
+    hash = "sha256-cm7Duje0bxl8CLe59c7g8quNxpSFUaPrf7ljrRznuMY=";
   };
 
   strictDeps = true;
