From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/32] llvmPackages.libcxx: enable structuredAttrs
Date: Sat, 15 Aug 2026 20:48:36 +0000
Message-ID: <553112.patch.e1d9e3e40f04@nixpkgs.nixlore.dev>
In-Reply-To: <553112@nixpkgs.nixlore.dev>
References: <553112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553112/commits/e1d9e3e40f048f94d4688785706c90c4cbdead86
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/libcxx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
index 2b97aea76cdc..995cedbcc98c 100644
--- a/pkgs/development/compilers/llvm/common/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/common/libcxx/default.nix
@@ -203,6 +203,8 @@ stdenv.mkDerivation (finalAttrs: {
     isLLVM = true;
   };
 
+  __structuredAttrs = true;
+
   meta = llvm_meta // {
     homepage = "https://libcxx.llvm.org/";
     description = "C++ standard library";
