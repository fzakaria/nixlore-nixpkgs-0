From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cudaPackages.nvcomp: 5.3.0 -> 6.0.0
Date: Wed, 14 Oct 2026 20:45:30 +0000
Message-ID: <574138.patch.66d6a3f2d032@nixpkgs.nixlore.dev>
In-Reply-To: <574138@nixpkgs.nixlore.dev>
References: <574138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574138/commits/66d6a3f2d0329e5a88c62cbf3e8cf5537dd352ef
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://docs.nvidia.com/cuda/nvcomp/release_notes.html

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../manifests/nvcomp/redistrib_5.3.0.json     | 57 -------------------
 .../manifests/nvcomp/redistrib_6.0.0.json     | 57 +++++++++++++++++++
 pkgs/top-level/cuda-packages.nix              | 16 +++---
 3 files changed, 65 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nvcomp/redistrib_5.3.0.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nvcomp/redistrib_6.0.0.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvcomp/redistrib_5.3.0.json b/pkgs/development/cuda-modules/_cuda/manifests/nvcomp/redistrib_5.3.0.json
deleted file mode 100644
index 42ef1333c7c9..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/nvcomp/redistrib_5.3.0.json
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-    "release_date": "2026-07-14",
-    "release_label": "5.3.0",
-    "release_product": "nvcomp",
-    "nvcomp": {
-        "version": "5.3.0.16",
-        "linux-x86_64": {
-            "cuda12": {
-                "relative_path": "nvcomp/linux-x86_64/nvcomp-linux-x86_64-5.3.0.16_cuda12-archive.tar.xz",
-                "sha256": "1def6bb0fa51d8ea3fe0c43ae1c58df2f63808ced7444267e14245583ec23f6f",
-                "md5": "a87829a014089f7201bd1a84f6bb2888",
-                "size": "54327468"
-            },
-            "cuda13": {
-                "relative_path": "nvcomp/linux-x86_64/nvcomp-linux-x86_64-5.3.0.16_cuda13-archive.tar.xz",
-                "sha256": "2c36f5af63c37e4afe13d14f912e84130e6a05f07b066547b3e028c4ca54c866",
-                "md5": "f78f5a98b24baff58e0c98487221e155",
-                "size": "46696884"
-            }
-        },
-        "cuda_variant": [
-            "12",
-            "13"
-        ],
-        "linux-sbsa": {
-            "cuda12": {
-                "relative_path": "nvcomp/linux-sbsa/nvcomp-linux-sbsa-5.3.0.16_cuda12-archive.tar.xz",
-                "sha256": "1c982830d3c0c4b9e6fc55822cfe4f26b56347ddfa29725ee14e1605291bf772",
-                "md5": "b5a2684579a5184a1bfe269bce72a27c",
-                "size": "53616944"
-            },
-            "cuda13": {
-                "relative_path": "nvcomp/linux-sbsa/nvcomp-linux-sbsa-5.3.0.16_cuda13-archive.tar.xz",
-                "sha256": "d0b42d81db2eed6725058359e6eb287b5d4748dcccc95c93f337bce15fc8c3bf",
-                "md5": "c50c53d76ab07686a86c387953b8db4e",
-                "size": "46521748"
-            }
-        },
-        "name": "NVIDIA nvCOMP library",
-        "license": "nvCOMP library",
-        "license_path": "nvcomp/LICENSE.txt",
-        "windows-x86_64": {
-            "cuda12": {
-                "relative_path": "nvcomp/windows-x86_64/nvcomp-windows-x86_64-5.3.0.16_cuda12-archive.zip",
-                "sha256": "8549b0815770dcbf4d8496dc988fc118f9b9eb58e99a1f74b5b8f31b0e452151",
-                "md5": "d93f44cbee8b27a06fa3a5137c30a8ae",
-                "size": "66899053"
-            },
-            "cuda13": {
-                "relative_path": "nvcomp/windows-x86_64/nvcomp-windows-x86_64-5.3.0.16_cuda13-archive.zip",
-                "sha256": "f5d8573d6dd48f40c394d19a26bb96fc3b94cd3a6f74fff43dd32e6df141c70d",
-                "md5": "7b3cdff063b2258564764f9fa3bcfaf3",
-                "size": "47340769"
-            }
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvcomp/redistrib_6.0.0.json b/pkgs/development/cuda-modules/_cuda/manifests/nvcomp/redistrib_6.0.0.json
new file mode 100644
index 000000000000..71cde70aed9b
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/nvcomp/redistrib_6.0.0.json
@@ -0,0 +1,57 @@
+{
+    "release_date": "2026-10-13",
+    "release_label": "6.0.0",
+    "release_product": "nvcomp",
+    "nvcomp": {
+        "name": "NVIDIA nvCOMP library",
+        "version": "6.0.0.12",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "nvcomp/linux-x86_64/nvcomp-linux-x86_64-6.0.0.12_cuda12-archive.tar.xz",
+                "sha256": "0c8d03cd9689f8c29e7d3863ffe2acc8c7ebd2cabe4a32f5a13b67c168801491",
+                "md5": "7aa5835ab46c5982e47ea82cfb6574c8",
+                "size": "60136160"
+            },
+            "cuda13": {
+                "relative_path": "nvcomp/linux-x86_64/nvcomp-linux-x86_64-6.0.0.12_cuda13-archive.tar.xz",
+                "sha256": "fc46eb005b1ad4d9ff6ee5b7c5b1892021adbe1b8db0ed12e9ded0df102e3611",
+                "md5": "7e59ae4a40655b5142acd479624ac108",
+                "size": "50168640"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "nvcomp/linux-sbsa/nvcomp-linux-sbsa-6.0.0.12_cuda12-archive.tar.xz",
+                "sha256": "f60479156f2bd7423f701f462f8526bd3003e5f1f0cdfa9e67b59e506a39776f",
+                "md5": "c7509d99d65edf974a2f559c38eb826c",
+                "size": "61322088"
+            },
+            "cuda13": {
+                "relative_path": "nvcomp/linux-sbsa/nvcomp-linux-sbsa-6.0.0.12_cuda13-archive.tar.xz",
+                "sha256": "4ec203f46630a0333b02b54ef81da1d3904542acd06ce78bb832f2c2ee7c24d1",
+                "md5": "4d88da4522439109f951544f49bbb7b2",
+                "size": "56406160"
+            }
+        },
+        "license": "nvCOMP library",
+        "license_path": "nvcomp/LICENSE.txt",
+        "windows-x86_64": {
+            "cuda12": {
+                "relative_path": "nvcomp/windows-x86_64/nvcomp-windows-x86_64-6.0.0.12_cuda12-archive.zip",
+                "sha256": "2ac99c4b5bc72ba091054bae6bd3a67d03cb723b1d24b47edf6f4fc06806c57a",
+                "md5": "f689e73719bc21caa08007becc8b1bec",
+                "size": "74704407"
+            },
+            "cuda13": {
+                "relative_path": "nvcomp/windows-x86_64/nvcomp-windows-x86_64-6.0.0.12_cuda13-archive.zip",
+                "sha256": "9887573b47667c1c3daabb4618c3428afc91cd719d8abc0c6f4e9dccd0889ed5",
+                "md5": "2de2fba9da2dbcda9c4bda8b50a91b25",
+                "size": "52992345"
+            }
+        }
+    }
+}
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 70a88ff5c547..f2db82794ee8 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -52,7 +52,7 @@ let
     cusparselt = "0.6.3";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
-    nvcomp = "5.3.0";
+    nvcomp = "6.0.0";
     nvjpeg2000 = "0.11.0";
     nvpl = "26.5";
     nvtiff = "0.8.0";
@@ -75,7 +75,7 @@ let
     cusparselt = "0.7.1";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
-    nvcomp = "5.3.0";
+    nvcomp = "6.0.0";
     nvjpeg2000 = "0.11.0";
     nvpl = "26.5";
     nvtiff = "0.8.0";
@@ -98,7 +98,7 @@ let
     cusparselt = "0.8.1";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
-    nvcomp = "5.3.0";
+    nvcomp = "6.0.0";
     nvjpeg2000 = "0.11.0";
     nvpl = "26.5";
     nvtiff = "0.8.0";
@@ -121,7 +121,7 @@ let
     cusparselt = "0.10.0";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
-    nvcomp = "5.3.0";
+    nvcomp = "6.0.0";
     nvjpeg2000 = "0.11.0";
     nvpl = "26.5";
     nvtiff = "0.8.0";
@@ -138,7 +138,7 @@ let
     cusparselt = "0.10.0";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
-    nvcomp = "5.3.0";
+    nvcomp = "6.0.0";
     nvjpeg2000 = "0.11.0";
     nvpl = "26.5";
     nvtiff = "0.8.0";
@@ -155,7 +155,7 @@ let
     cusparselt = "0.10.0";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
-    nvcomp = "5.3.0";
+    nvcomp = "6.0.0";
     nvjpeg2000 = "0.11.0";
     nvpl = "26.5";
     nvtiff = "0.8.0";
@@ -172,7 +172,7 @@ let
     cusparselt = "0.10.0";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
-    nvcomp = "5.3.0";
+    nvcomp = "6.0.0";
     nvjpeg2000 = "0.11.0";
     nvpl = "26.5";
     nvtiff = "0.8.0";
@@ -189,7 +189,7 @@ let
     cusparselt = "0.10.0";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
-    nvcomp = "5.3.0";
+    nvcomp = "6.0.0";
     nvjpeg2000 = "0.11.0";
     nvpl = "26.5";
     nvtiff = "0.8.0";
