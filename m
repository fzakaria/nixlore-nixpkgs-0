From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/35] cudaPackages.libcurand: fix description and changelog
Date: Sun, 04 Oct 2026 14:24:59 +0000
Message-ID: <570160.patch.42930e72caef@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/42930e72caef2598838af6a7aeb41693f9cf2d3d
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/cuda-modules/packages/libcurand.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/libcurand.nix b/pkgs/development/cuda-modules/packages/libcurand.nix
index e05287b1c2d0..93f4ea20f4a1 100644
--- a/pkgs/development/cuda-modules/packages/libcurand.nix
+++ b/pkgs/development/cuda-modules/packages/libcurand.nix
@@ -13,12 +13,11 @@ buildRedist {
   ];
 
   meta = {
-    description = "Helper module for the cuBLASMp library that allows it to efficiently perform communications between different GPUs";
+    description = "GPU-accelerated random number generation library";
     longDescription = ''
-      Communication Abstraction Library (CAL) is a helper module for the cuBLASMp library that allows it to
-      efficiently perform communications between different GPUs.
+      The cuRAND library provides facilities that focus on the simple and efficient generation of high-quality
+      pseudorandom and quasirandom numbers.
     '';
     homepage = "https://developer.nvidia.com/curand";
-    changelog = "https://docs.nvidia.com/cuda/cublasmp/release_notes";
   };
 }
