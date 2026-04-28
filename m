From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/42] cudaPackages.libcublasmp: update changelog
Date: Tue, 28 Apr 2026 22:00:56 +0000
Message-ID: <514568.patch.1c780ed47c4a@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/1c780ed47c4a814b8472311499e76fb697c09cb5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/libcublasmp.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/libcublasmp.nix b/pkgs/development/cuda-modules/packages/libcublasmp.nix
index cd77b6dcb56a..7253627428c7 100644
--- a/pkgs/development/cuda-modules/packages/libcublasmp.nix
+++ b/pkgs/development/cuda-modules/packages/libcublasmp.nix
@@ -37,7 +37,7 @@ buildRedist {
       cuBLASMp is compatible with 2D block-cyclic data layout and provides PBLAS-like C APIs.
     '';
     homepage = "https://docs.nvidia.com/cuda/cublasmp";
-    changelog = "https://docs.nvidia.com/cuda/cublasmp/release_notes";
+    changelog = "https://docs.nvidia.com/cuda/cublasmp/release_notes/";
     license = _cuda.lib.licenses.math_sdk_sla;
   };
 }
