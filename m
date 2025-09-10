From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fex: 2508.1 -> 2509
Date: Wed, 10 Sep 2025 00:04:57 +0000
Message-ID: <441617.patch.d752d2862aeb@nixpkgs.nixlore.dev>
In-Reply-To: <441617@nixpkgs.nixlore.dev>
References: <441617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441617/commits/d752d2862aebfb87bc98d8e983cd3021e4ae6bae
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fex/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
index a2186cff8ab1..726502a66264 100644
--- a/pkgs/by-name/fe/fex/package.nix
+++ b/pkgs/by-name/fe/fex/package.nix
@@ -10,6 +10,7 @@
   nix-update-script,
   xxHash,
   fmt,
+  range-v3,
   nasm,
   buildEnv,
   writeText,
@@ -90,14 +91,14 @@ let
 in
 llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "fex";
-  version = "2508.1";
+  version = "2509";
 
   src = fetchFromGitHub {
     owner = "FEX-Emu";
     repo = "FEX";
     tag = "FEX-${finalAttrs.version}";
 
-    hash = "sha256-yWUZF/Chgi9bd5gF9qU1jiiIvHOHBUw7tLWxyNUZy9g=";
+    hash = "sha256-Dq87cx7tv+HJvpy57L8dcApE+3E8VEyyTYKhDyoUfVU=";
 
     leaveDotGit = true;
     postFetch = ''
@@ -175,6 +176,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     xxHash
     fmt
+    range-v3
     pkgsCross64.buildPackages.clang
     pkgsCross32.buildPackages.clang
     libclang
