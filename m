From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/35] cudaPackages.cuquantum: 25.09.0 -> 26.09.0
Date: Sun, 04 Oct 2026 14:24:37 +0000
Message-ID: <570160.patch.0ae1fe86c48d@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/0ae1fe86c48d2e6a9f99aa94b0c4113e34a482c1
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

26.09.0 requires cuTENSOR 2.8.0 or newer.

Changelog: https://docs.nvidia.com/cuda/cuquantum/latest/cuquantum-sdk-release-notes.html

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../_cuda/manifests/cuquantum/README.md       |  2 +
 .../cuquantum/redistrib_25.09.0.json          | 43 -------------------
 .../cuquantum/redistrib_26.09.0.json          | 43 +++++++++++++++++++
 pkgs/top-level/cuda-packages.nix              | 16 +++----
 4 files changed, 53 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cuquantum/redistrib_25.09.0.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cuquantum/redistrib_26.09.0.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/README.md b/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/README.md
index e9601dcb9d9c..9a122c500836 100644
--- a/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/README.md
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/README.md
@@ -3,3 +3,5 @@
 Link: <https://developer.download.nvidia.com/compute/cuquantum/redist/>
 
 Requirements: <https://docs.nvidia.com/cuda/cuquantum/latest/getting-started/index.html#dependencies>
+
+NOTE: 26.09.0 requires cuTENSOR 2.8.0 or newer.
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/redistrib_25.09.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/redistrib_25.09.0.json
deleted file mode 100644
index a66a8c10a557..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/redistrib_25.09.0.json
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-    "release_date": "2025-09-08",
-    "release_label": "25.09.0",
-    "release_product": "cuquantum",
-    "cuquantum": {
-        "name": "NVIDIA cuQuantum",
-        "license": "cuQuantum",
-        "license_path": "cuquantum/LICENSE.txt",
-        "version": "25.09.0.7",
-        "linux-x86_64": {
-            "cuda12": {
-                "relative_path": "cuquantum/linux-x86_64/cuquantum-linux-x86_64-25.09.0.7_cuda12-archive.tar.xz",
-                "sha256": "fec8fcceeb9b62f2dff37834a9cd44c6ab05486dec0ebc5ae3452dd8d6390ea0",
-                "md5": "b57e63b14a2a83115fc11ebb0fa93f61",
-                "size": "115548260"
-            },
-            "cuda13": {
-                "relative_path": "cuquantum/linux-x86_64/cuquantum-linux-x86_64-25.09.0.7_cuda13-archive.tar.xz",
-                "sha256": "3f1e706c0ee582341ec4f103d37c92d90ef16d1cfac42f502c44b2feb6861dd9",
-                "md5": "9e11c71d25231c962b8df11adb4e570b",
-                "size": "119378588"
-            }
-        },
-        "cuda_variant": [
-            "12",
-            "13"
-        ],
-        "linux-sbsa": {
-            "cuda12": {
-                "relative_path": "cuquantum/linux-sbsa/cuquantum-linux-sbsa-25.09.0.7_cuda12-archive.tar.xz",
-                "sha256": "b63237e122a32f2576118297c291597815c9c3573daf5c9b4592ada7af13fc17",
-                "md5": "5b7d6dcf44d2e80eb155a22574b71b3a",
-                "size": "115171716"
-            },
-            "cuda13": {
-                "relative_path": "cuquantum/linux-sbsa/cuquantum-linux-sbsa-25.09.0.7_cuda13-archive.tar.xz",
-                "sha256": "629d3e6749ac49e96de4469477d3b0172581896c7273890bc355420b344fac87",
-                "md5": "624ddcbf89311a43f2d7fb6671e37c6b",
-                "size": "119179132"
-            }
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/redistrib_26.09.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/redistrib_26.09.0.json
new file mode 100644
index 000000000000..f6c6ef038065
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/redistrib_26.09.0.json
@@ -0,0 +1,43 @@
+{
+    "release_date": "2026-09-10",
+    "release_label": "26.09.0",
+    "release_product": "cuquantum",
+    "cuquantum": {
+        "name": "NVIDIA cuQuantum",
+        "license": "cuQuantum",
+        "license_path": "cuquantum/LICENSE.txt",
+        "version": "26.09.0.8",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "cuquantum/linux-x86_64/cuquantum-linux-x86_64-26.09.0.8_cuda12-archive.tar.xz",
+                "sha256": "b908cc21b032a83cf3c157a00e5fb230efa54035920d20a73c16568e6ee17ad7",
+                "md5": "0351b60bb4cbd2a4a7ea0db156b139b1",
+                "size": "242065308"
+            },
+            "cuda13": {
+                "relative_path": "cuquantum/linux-x86_64/cuquantum-linux-x86_64-26.09.0.8_cuda13-archive.tar.xz",
+                "sha256": "92ecbba2b5783db20a966aa67e24206501eef3907ec09dd51cfb4753aea65731",
+                "md5": "9403535af63f7ad58ce748e7fa80fee7",
+                "size": "247873656"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "cuquantum/linux-sbsa/cuquantum-linux-sbsa-26.09.0.8_cuda12-archive.tar.xz",
+                "sha256": "23089657fd50470cdcfbccb48acc36e501ec3b927fa58279b8729a85e99078cb",
+                "md5": "5c244a44e6025e0b4653b1465b274838",
+                "size": "242723752"
+            },
+            "cuda13": {
+                "relative_path": "cuquantum/linux-sbsa/cuquantum-linux-sbsa-26.09.0.8_cuda13-archive.tar.xz",
+                "sha256": "5698f5a97572e35653d55d87fc15428ea4a10911e711b82e0d5162efc152db67",
+                "md5": "2e610f607b7674fd44d8f883183b5a5b",
+                "size": "247096484"
+            }
+        }
+    }
+}
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 63d84f9a448c..35ace7b9fbbf 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -32,7 +32,7 @@ let
       cuda = "12.6.3";
       cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
       cudss = "0.8.0";
-      cuquantum = "25.09.0";
+      cuquantum = "26.09.0";
       cusolvermp = "0.9.1";
       cusparselt = "0.6.3";
       cutensor = "2.8.1";
@@ -59,7 +59,7 @@ let
       cuda = "12.8.2";
       cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
       cudss = "0.8.0";
-      cuquantum = "25.09.0";
+      cuquantum = "26.09.0";
       cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
       cutensor = "2.8.1";
@@ -86,7 +86,7 @@ let
       cuda = "12.9.2";
       cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
       cudss = "0.8.0";
-      cuquantum = "25.09.0";
+      cuquantum = "26.09.0";
       cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
       cutensor = "2.8.1";
@@ -117,7 +117,7 @@ let
       cudnn =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
       cudss = "0.8.0";
-      cuquantum = "25.09.0";
+      cuquantum = "26.09.0";
       cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
       cutensor = "2.8.1";
@@ -140,7 +140,7 @@ let
       cudnn =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
       cudss = "0.8.0";
-      cuquantum = "25.09.0";
+      cuquantum = "26.09.0";
       cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
       cutensor = "2.8.1";
@@ -163,7 +163,7 @@ let
       cudnn =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
       cudss = "0.8.0";
-      cuquantum = "25.09.0";
+      cuquantum = "26.09.0";
       cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
       cutensor = "2.8.1";
@@ -186,7 +186,7 @@ let
       cudnn =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
       cudss = "0.8.0";
-      cuquantum = "25.09.0";
+      cuquantum = "26.09.0";
       cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
       cutensor = "2.8.1";
@@ -209,7 +209,7 @@ let
       cudnn =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
       cudss = "0.8.0";
-      cuquantum = "25.09.0";
+      cuquantum = "26.09.0";
       cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
       cutensor = "2.8.1";
