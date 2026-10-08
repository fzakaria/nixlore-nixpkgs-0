From: "stefan" <stefan.r.boca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] cudaPackages.cuda_tileiras: init
Date: Thu, 08 Oct 2026 23:18:01 +0000
Message-ID: <571916.patch.37cc6b0bcb25@nixpkgs.nixlore.dev>
In-Reply-To: <571916@nixpkgs.nixlore.dev>
References: <571916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571916/commits/37cc6b0bcb2535130a364fc2df2088429381bf4e
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/packages/cuda_tileiras.nix   | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/packages/cuda_tileiras.nix

diff --git a/pkgs/development/cuda-modules/packages/cuda_tileiras.nix b/pkgs/development/cuda-modules/packages/cuda_tileiras.nix
new file mode 100644
index 000000000000..190b26c246ad
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cuda_tileiras.nix
@@ -0,0 +1,25 @@
+{ buildRedist }:
+buildRedist {
+  redistName = "cuda";
+  pname = "cuda_tileiras";
+
+  outputs = [
+    "out"
+  ];
+
+  meta = {
+    description = "CUDA TileIR Assembler";
+    longDescription = ''
+      NVIDIA® CUDA® Tile is a tile-based GPU programming model that targets
+      portability for NVIDIA Tensor Cores. CUDA Tile unlocks peak GPU
+      performance with a programming model that simplifies the creation of
+      optimized, tile-based kernels across NVIDIA platforms.
+
+      Tile IR offers a high-level yet explicit target for code generation that
+      abstracts away generation-specific hardware details while exposing the
+      massive parallelism of the GPU for next-generation compute frameworks in
+      a stable and versioned manner.
+    '';
+    homepage = "https://developer.nvidia.com/cuda/tile";
+  };
+}
