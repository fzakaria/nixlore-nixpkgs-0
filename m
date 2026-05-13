From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.libcusolvermp: 0.7.0 -> 0.8.0
Date: Wed, 13 May 2026 08:20:18 +0000
Message-ID: <519690.patch.4009183fe696@nixpkgs.nixlore.dev>
In-Reply-To: <519690@nixpkgs.nixlore.dev>
References: <519690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519690/commits/4009183fe69619ddba167353ed16c6ee343bd882
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://docs.nvidia.com/cuda/cusolvermp/release_notes/index.html#cusolvermp-v0-8-0
---
 .../manifests/cusolvermp/redistrib_0.7.0.json | 43 -------------------
 .../manifests/cusolvermp/redistrib_0.8.0.json | 43 +++++++++++++++++++
 pkgs/top-level/cuda-packages.nix              | 12 +++---
 3 files changed, 49 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cusolvermp/redistrib_0.7.0.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cusolvermp/redistrib_0.8.0.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cusolvermp/redistrib_0.7.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cusolvermp/redistrib_0.7.0.json
deleted file mode 100644
index 8181beabbec6..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/cusolvermp/redistrib_0.7.0.json
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-    "release_date": "2025-08-12",
-    "release_label": "0.7.0",
-    "release_product": "cusolvermp",
-    "libcusolvermp": {
-        "name": "NVIDIA libcusolvermp library",
-        "license": "libcusolvermp library",
-        "license_path": "libcusolvermp/LICENSE.txt",
-        "version": "0.7.0.833",
-        "linux-x86_64": {
-            "cuda12": {
-                "relative_path": "libcusolvermp/linux-x86_64/libcusolvermp-linux-x86_64-0.7.0.833_cuda12-archive.tar.xz",
-                "sha256": "5383f35eefd45cc0a5cbd173a4a353941f02b912eb2f8d3a85c30345054df5e9",
-                "md5": "f9cf72595e8ff6d72a68b4a23ccc9973",
-                "size": "9293812"
-            },
-            "cuda13": {
-                "relative_path": "libcusolvermp/linux-x86_64/libcusolvermp-linux-x86_64-0.7.0.833_cuda13-archive.tar.xz",
-                "sha256": "4a4bf2d08dad3a276b33f9356f8cd8b5b2a70201257a277c83bb3cfdb7a7107a",
-                "md5": "a95c2c6a6f8d9c07ee99ca1545a71967",
-                "size": "8014464"
-            }
-        },
-        "cuda_variant": [
-            "12",
-            "13"
-        ],
-        "linux-sbsa": {
-            "cuda12": {
-                "relative_path": "libcusolvermp/linux-sbsa/libcusolvermp-linux-sbsa-0.7.0.833_cuda12-archive.tar.xz",
-                "sha256": "a0012c5be7ac742a26cf8894bed3c703edea84eddf0d5dca42d35582622ffb9b",
-                "md5": "626c1e35145fa495a7708c5fff007866",
-                "size": "9214676"
-            },
-            "cuda13": {
-                "relative_path": "libcusolvermp/linux-sbsa/libcusolvermp-linux-sbsa-0.7.0.833_cuda13-archive.tar.xz",
-                "sha256": "51b80fc5cdeb197b3e9b1de393a8413943ccb2d0e7509c6a183816be83123260",
-                "md5": "6338b4e581a076214581ec650f9eb92e",
-                "size": "7605548"
-            }
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cusolvermp/redistrib_0.8.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cusolvermp/redistrib_0.8.0.json
new file mode 100644
index 000000000000..a818a170b2b1
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cusolvermp/redistrib_0.8.0.json
@@ -0,0 +1,43 @@
+{
+    "release_date": "2026-04-13",
+    "release_label": "0.8.0",
+    "release_product": "cusolvermp",
+    "libcusolvermp": {
+        "name": "NVIDIA libcusolvermp library",
+        "license": "libcusolvermp library",
+        "license_path": "libcusolvermp/LICENSE.txt",
+        "version": "0.8.0.3126",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "libcusolvermp/linux-x86_64/libcusolvermp-linux-x86_64-0.8.0.3126_cuda12-archive.tar.xz",
+                "sha256": "3215039d5e5ab2a2c47b53e15f0dbc2341bd757a747e5400a049008a3dd65883",
+                "md5": "abb3954160ce2318afbd7dc2fb4fd6fb",
+                "size": "10575328"
+            },
+            "cuda13": {
+                "relative_path": "libcusolvermp/linux-x86_64/libcusolvermp-linux-x86_64-0.8.0.3126_cuda13-archive.tar.xz",
+                "sha256": "9cc471e19cd1593bc5dd95dca3cd0b444c1bb206293550f15e3b3a202d3441f5",
+                "md5": "d9935bc5ad617078a57f80aadd30215b",
+                "size": "10829960"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "libcusolvermp/linux-sbsa/libcusolvermp-linux-sbsa-0.8.0.3126_cuda12-archive.tar.xz",
+                "sha256": "e84a24fd6448e97a1d8574bda190aa623c24bddb088f5aab1ab7aecda6297e3f",
+                "md5": "09659b0cac2a50e5cdf541563da65ace",
+                "size": "9736672"
+            },
+            "cuda13": {
+                "relative_path": "libcusolvermp/linux-sbsa/libcusolvermp-linux-sbsa-0.8.0.3126_cuda13-archive.tar.xz",
+                "sha256": "100fa8918b609bf1beb194526a45994b56dde662659dfbc98e183df97be1217f",
+                "md5": "625bc54b050c68c02dd28bff68bfb252",
+                "size": "10690004"
+            }
+        }
+    }
+}
\ No newline at end of file
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 13230c572a4c..e1432c948d41 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -28,7 +28,7 @@ let
       cudnn = "9.13.0";
       cudss = "0.6.0";
       cuquantum = "25.09.0";
-      cusolvermp = "0.7.0";
+      cusolvermp = "0.8.0";
       cusparselt = "0.6.3";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
@@ -55,7 +55,7 @@ let
       cudnn = "9.13.0";
       cudss = "0.6.0";
       cuquantum = "25.09.0";
-      cusolvermp = "0.7.0";
+      cusolvermp = "0.8.0";
       cusparselt = "0.8.1";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
@@ -82,7 +82,7 @@ let
       cudnn = "9.13.0";
       cudss = "0.6.0";
       cuquantum = "25.09.0";
-      cusolvermp = "0.7.0";
+      cusolvermp = "0.8.0";
       cusparselt = "0.8.1";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
@@ -112,7 +112,7 @@ let
       cudnn = "9.13.0";
       cudss = "0.6.0";
       cuquantum = "25.09.0";
-      cusolvermp = "0.7.0";
+      cusolvermp = "0.8.0";
       cusparselt = "0.8.1";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
@@ -134,7 +134,7 @@ let
       cudnn = "9.13.0";
       cudss = "0.6.0";
       cuquantum = "25.09.0";
-      cusolvermp = "0.7.0";
+      cusolvermp = "0.8.0";
       cusparselt = "0.8.1";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
@@ -156,7 +156,7 @@ let
       cudnn = "9.13.0";
       cudss = "0.6.0";
       cuquantum = "25.09.0";
-      cusolvermp = "0.7.0";
+      cusolvermp = "0.8.0";
       cusparselt = "0.8.1";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
