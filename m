From: "Brandon Chinn" <brandonchinn178@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] hooky: 1.0.9 -> 1.0.10
Date: Sat, 21 Nov 2026 00:32:11 +0000
Message-ID: <591097.patch.7f2c050e558c@nixpkgs.nixlore.dev>
In-Reply-To: <591097@nixpkgs.nixlore.dev>
References: <591097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591097/commits/7f2c050e558c26c533abb3277dd1aeb05dfc576c
X-GitHub-Login: brandonchinn178
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hooky/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/hooky/package.nix b/pkgs/by-name/ho/hooky/package.nix
index 55cfadbdb255..a1cef4252d5d 100644
--- a/pkgs/by-name/ho/hooky/package.nix
+++ b/pkgs/by-name/ho/hooky/package.nix
@@ -15,13 +15,13 @@ let
     { mkDerivation }:
     mkDerivation {
       pname = "hooky";
-      version = "1.0.9";
+      version = "1.0.10";
 
       src = fetchFromGitHub {
         owner = "brandonchinn178";
         repo = "hooky";
-        rev = "5f44d5ed4ce4c7a7d58b28e3ca94c1d23a52a028";
-        hash = "sha256-DTTuYqrsp4M2Nut4zYhq9EMhgG7QG0WeO7wUAgpxTf4=";
+        rev = "dc8782d851a5ff9f8ea5492ee35995e96eac2b4c";
+        hash = "sha256-0s3liyLLoDnzQ8iuMa9LucClkKS3WSxRnzHOuJY6/g4=";
       };
 
       isLibrary = true;
@@ -32,6 +32,7 @@ let
         bytestring
         concurrent-output
         containers
+        data-default
         deepseq
         directory
         file-io
@@ -58,6 +59,7 @@ let
       ];
       testHaskellDepends = with haskellPackages; [
         base
+        data-default
         directory
         filepath
         process
