From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] triton-llvm: 23.0.0-unstable-2026-01-29 -> 23.0.0-unstable-2026-06-16
Date: Fri, 19 Jun 2026 20:55:29 +0000
Message-ID: <533426.patch.6937c1b36826@nixpkgs.nixlore.dev>
In-Reply-To: <533426@nixpkgs.nixlore.dev>
References: <533426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533426/commits/6937c1b36826bb6708c9ffa14e876474c9c41347
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/triton-llvm/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/triton-llvm/package.nix b/pkgs/by-name/tr/triton-llvm/package.nix
index 96d0181b162d..491e88e7184a 100644
--- a/pkgs/by-name/tr/triton-llvm/package.nix
+++ b/pkgs/by-name/tr/triton-llvm/package.nix
@@ -68,7 +68,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "triton-llvm";
-  version = "23.0.0-unstable-2026-01-29"; # See https://github.com/llvm/llvm-project/blob/main/cmake/Modules/LLVMVersion.cmake
+  version = "23.0.0-unstable-2026-06-16"; # See https://github.com/llvm/llvm-project/blob/main/cmake/Modules/LLVMVersion.cmake
 
   __structuredAttrs = true;
 
@@ -82,12 +82,12 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
-  # See https://github.com/triton-lang/triton/blob/main/cmake/llvm-hash.txt
+  # See https://github.com/triton-lang/triton/blob/v3.7.1/cmake/llvm-hash.txt
   src = fetchFromGitHub {
     owner = "llvm";
     repo = "llvm-project";
-    rev = "ac5dc54d509169d387fcfd495d71853d81c46484";
-    hash = "sha256-tA1KcZqyPsgfxQs9tbNhX11oFcNGJefxWmfCpYqdI9M=";
+    rev = "1f126a6dea50d185c0781743a667390037ae88bd";
+    hash = "sha256-U14/YrUkTsjtEWoaegASN0oyQ08E11sTRs6DuNeqxnE=";
   };
 
   nativeBuildInputs = [
