From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] fixup! rustc: allow binary blobs in llvm test data
Date: Wed, 02 Dec 2026 11:33:47 +0000
Message-ID: <596565.patch.52a0eca589f5@nixpkgs.nixlore.dev>
In-Reply-To: <596565@nixpkgs.nixlore.dev>
References: <596565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596565/commits/52a0eca589f53957a2a458e55343041a66734793
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/rustc.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index c51764edf97d..35530754aed8 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -67,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
   allowBinaryBlobPaths = [
     "src/llvm-project/*/test"
     "src/llvm-project/*/unittests"
+    "vendor"
   ];
 
   __darwinAllowLocalNetworking = true;
