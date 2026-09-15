From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] tokenspeed-triton-llvm: 23.0.0-unstable-2026-04-08 -> 24.0.0-unstable-2026-08-03
Date: Tue, 15 Sep 2026 08:30:29 +0000
Message-ID: <563508.patch.179fb3603e2c@nixpkgs.nixlore.dev>
In-Reply-To: <563508@nixpkgs.nixlore.dev>
References: <563508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563508/commits/179fb3603e2c735f8e0b834317fd037f5a869c45
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tokenspeed-triton-llvm/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/to/tokenspeed-triton-llvm/package.nix b/pkgs/by-name/to/tokenspeed-triton-llvm/package.nix
index 568542fccfe3..87132a6c939b 100644
--- a/pkgs/by-name/to/tokenspeed-triton-llvm/package.nix
+++ b/pkgs/by-name/to/tokenspeed-triton-llvm/package.nix
@@ -38,16 +38,16 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "tokenspeed-triton-llvm";
-  version = "23.0.0-unstable-2026-04-08"; # See cmake/Modules/LLVMVersion.cmake
+  version = "24.0.0-unstable-2026-08-03"; # See cmake/Modules/LLVMVersion.cmake
   __structuredAttrs = true;
   strictDeps = true;
 
-  # See https://github.com/lightseekorg/triton/blob/v3.7.10.post20260531/cmake/llvm-info.json
+  # See https://github.com/lightseekorg/triton/blob/v3.8.10.post20260920/cmake/llvm-info.json
   src = fetchFromGitHub {
     owner = "llvm";
     repo = "llvm-project";
-    rev = "87717bf9f81f7b29466c5d9a30a3453bdfc93941";
-    hash = "sha256-8+Q19pOgovZgpN0it5TDrrQfXZFGiIRoP0Ha5dLQJp0=";
+    rev = "b010a18d2b648cab83c83967ff26b8fde11acdc6";
+    hash = "sha256-stgOKrTcZo6eq/oOkIRo89t/lIJ2ADFzh7XHuNdxeJs=";
   };
 
   nativeBuildInputs = [
