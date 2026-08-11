From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lld.meta.mainProgram: init
Date: Tue, 11 Aug 2026 19:56:18 +0000
Message-ID: <551595.patch.66e157aac1dd@nixpkgs.nixlore.dev>
In-Reply-To: <551595@nixpkgs.nixlore.dev>
References: <551595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551595/commits/66e157aac1dd51adaed47b14dcddead71a5505e0
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/lld/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/llvm/common/lld/default.nix b/pkgs/development/compilers/llvm/common/lld/default.nix
index 1940724ff1d7..6d19406af797 100644
--- a/pkgs/development/compilers/llvm/common/lld/default.nix
+++ b/pkgs/development/compilers/llvm/common/lld/default.nix
@@ -85,5 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
       WebAssembly in descending order of completeness. Internally, LLD consists
       of several different linkers.
     '';
+    mainProgram = "lld";
   };
 })
