From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] cudaPackages.libcublasmp: 0.10.0 -> 0.11.0
Date: Fri, 30 Oct 2026 20:00:29 +0000
Message-ID: <581112.patch.63817e6a2ac3@nixpkgs.nixlore.dev>
In-Reply-To: <581112@nixpkgs.nixlore.dev>
References: <581112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581112/commits/63817e6a2ac370bc42be234c65919df4bc6f6ff0
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://docs.nvidia.com/cuda/cublasmp/release_notes/index.html

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manifests/cublasmp/redistrib_0.10.0.json  | 43 -------------------
 .../manifests/cublasmp/redistrib_0.11.0.json  | 43 +++++++++++++++++++
 pkgs/top-level/cuda-packages.nix              | 16 +++----
 3 files changed, 51 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cublasmp/redistrib_0.10.0.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cublasmp/redistrib_0.11.0.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cublasmp/redistrib_0.10.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cublasmp/redistrib_0.10.0.json
deleted file mode 100644
index ca68d4d8c068..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/cublasmp/redistrib_0.10.0.json
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-    "release_date": "2026-07-13",
-    "release_label": "0.10.0",
-    "release_product": "cublasmp",
-    "libcublasmp": {
-        "name": "NVIDIA cuBLASMp library",
-        "license": "cuBLASMp library",
-        "license_path": "libcublasmp/LICENSE.txt",
-        "version": "0.10.0.3695",
-        "linux-x86_64": {
-            "cuda12": {
-                "relative_path": "libcublasmp/linux-x86_64/libcublasmp-linux-x86_64-0.10.0.3695_cuda12-archive.tar.xz",
-                "sha256": "70489226490bae6a86a9d3fd0a9c68a79c5db0c1d8ea1e569b59fc4450c2a5e7",
-                "md5": "e63c1127b9574bde2d31583b338ad059",
-                "size": "17457588"
-            },
-            "cuda13": {
-                "relative_path": "libcublasmp/linux-x86_64/libcublasmp-linux-x86_64-0.10.0.3695_cuda13-archive.tar.xz",
-                "sha256": "0c5012ce562a495ce9c38c5eb72e77e49fce56303b8e844de1e137e143279760",
-                "md5": "bb8fea09ae7296c6cb8dc74e030bb69e",
-                "size": "9620452"
-            }
-        },
-        "cuda_variant": [
-            "12",
-            "13"
-        ],
-        "linux-sbsa": {
-            "cuda12": {
-                "relative_path": "libcublasmp/linux-sbsa/libcublasmp-linux-sbsa-0.10.0.3695_cuda12-archive.tar.xz",
-                "sha256": "b9450bc5c5991663c7babd6c4d4dac8d5e7036b65ec122cdd89e3c94dd3fe1bd",
-                "md5": "6460ca5f29cdd97fc29acaf33267b923",
-                "size": "17308836"
-            },
-            "cuda13": {
-                "relative_path": "libcublasmp/linux-sbsa/libcublasmp-linux-sbsa-0.10.0.3695_cuda13-archive.tar.xz",
-                "sha256": "795112489580b9f8cb615a67ed1d3d9248941910e06574898d5b15ff14d33167",
-                "md5": "270d7fe6e34b73bc6658ab6226951474",
-                "size": "9486832"
-            }
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cublasmp/redistrib_0.11.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cublasmp/redistrib_0.11.0.json
new file mode 100644
index 000000000000..9bce0d7a92ed
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cublasmp/redistrib_0.11.0.json
@@ -0,0 +1,43 @@
+{
+    "release_date": "2026-10-28",
+    "release_label": "0.11.0",
+    "release_product": "cublasmp",
+    "libcublasmp": {
+        "name": "NVIDIA cuBLASMp library",
+        "license": "cuBLASMp library",
+        "license_path": "libcublasmp/LICENSE.txt",
+        "version": "0.11.0.4074",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "libcublasmp/linux-x86_64/libcublasmp-linux-x86_64-0.11.0.4074_cuda12-archive.tar.xz",
+                "sha256": "1081732939c40e0b197e9cdb3bd34bbd02f7681a955b3950073b04811d1e5fb8",
+                "md5": "d3a85e0b7606185d0bd02e8c7389608f",
+                "size": "17576684"
+            },
+            "cuda13": {
+                "relative_path": "libcublasmp/linux-x86_64/libcublasmp-linux-x86_64-0.11.0.4074_cuda13-archive.tar.xz",
+                "sha256": "01cae55105049a6a449b6cf88c6b9f2228434b89afe20e7bed944a1955eeb89f",
+                "md5": "5488bc559cb503c365fb9012c84ea1a9",
+                "size": "11405776"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "libcublasmp/linux-sbsa/libcublasmp-linux-sbsa-0.11.0.4074_cuda12-archive.tar.xz",
+                "sha256": "87f4509f3b9b763b5343a20893807a048ea4342514ecea027b1d780809161658",
+                "md5": "f23cfd49d1f4a159ebcf869c1f9b4adc",
+                "size": "17340676"
+            },
+            "cuda13": {
+                "relative_path": "libcublasmp/linux-sbsa/libcublasmp-linux-sbsa-0.11.0.4074_cuda13-archive.tar.xz",
+                "sha256": "0f3024a03d01c5bb131043f6df1f9dd91d19d841cb7d0b2bb2e908e0c12c5e08",
+                "md5": "4d450282ef040e6bbab21c300169d916",
+                "size": "11265848"
+            }
+        }
+    }
+}
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 8f03d107b6c1..5352ee8e62b3 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -52,7 +52,7 @@ let
 
   cudaPackages_12_6 = mkCudaPackages {
     cublasdx = "25.06.1";
-    cublasmp = "0.10.0";
+    cublasmp = "0.11.0";
     cuda = "12.6.3";
     cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
     cudss = "0.8.0";
@@ -77,7 +77,7 @@ let
   cudaPackages_12_8 = mkCudaPackages {
     cublas = "12.8.5";
     cublasdx = "25.06.1";
-    cublasmp = "0.10.0";
+    cublasmp = "0.11.0";
     cuda = "12.8.2";
     cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
     cudss = "0.8.0";
@@ -102,7 +102,7 @@ let
   cudaPackages_12_9 = mkCudaPackages {
     cublas = "12.9.3";
     cublasdx = "25.06.1";
-    cublasmp = "0.10.0";
+    cublasmp = "0.11.0";
     cuda = "12.9.2";
     cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
     cudss = "0.8.0";
@@ -127,7 +127,7 @@ let
   cudaPackages_13_0 = mkCudaPackages {
     cublas = "13.1.2";
     cublasdx = "26.06.1";
-    cublasmp = "0.10.0";
+    cublasmp = "0.11.0";
     cuda = "13.0.3";
     cudnn = "9.27.0";
     cudss = "0.8.0";
@@ -145,7 +145,7 @@ let
 
   cudaPackages_13_1 = mkCudaPackages {
     cublasdx = "26.06.1";
-    cublasmp = "0.10.0";
+    cublasmp = "0.11.0";
     cuda = "13.1.2";
     cudnn = "9.27.0";
     cudss = "0.8.0";
@@ -164,7 +164,7 @@ let
   cudaPackages_13_2 = mkCudaPackages {
     cublas = "13.4.3";
     cublasdx = "26.06.1";
-    cublasmp = "0.10.0";
+    cublasmp = "0.11.0";
     cuda = "13.2.2";
     cudnn = "9.27.0";
     cudss = "0.8.0";
@@ -183,7 +183,7 @@ let
   cudaPackages_13_3 = mkCudaPackages {
     cublas = "13.6.3";
     cublasdx = "26.06.1";
-    cublasmp = "0.10.0";
+    cublasmp = "0.11.0";
     cuda = "13.3.1";
     cudnn = "9.27.0";
     cudss = "0.8.0";
@@ -202,7 +202,7 @@ let
   cudaPackages_13_4 = mkCudaPackages {
     cublas = "13.8.2";
     cublasdx = "26.06.1";
-    cublasmp = "0.10.0";
+    cublasmp = "0.11.0";
     cuda = "13.4.3";
     cudnn = "9.27.0";
     cudss = "0.8.0";
