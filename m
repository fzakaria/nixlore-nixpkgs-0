From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp: replace `git` with `gitMinimal`
Date: Sat, 15 Nov 2025 15:49:14 +0000
Message-ID: <461965.patch.4a70283d2727@nixpkgs.nixlore.dev>
In-Reply-To: <461965@nixpkgs.nixlore.dev>
References: <461965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461965/commits/4a70283d2727c5f791125df7883a2063392ce8f0
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llama-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 975e361a58eb..765d4a194fc6 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -36,7 +36,7 @@
   vulkan-headers,
   vulkan-loader,
   ninja,
-  git,
+  gitMinimal,
 }:
 
 let
@@ -92,7 +92,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     cmake
     ninja
     pkg-config
-    git
+    gitMinimal
   ]
   ++ optionals cudaSupport [
     cudaPackages.cuda_nvcc
