From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/99] cudaPackages.libcusparse_lt: 0.7.1 -> 0.8.1
Date: Thu, 28 Aug 2025 00:23:39 +0000
Message-ID: <437723.patch.31dc7efe56b4@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/31dc7efe56b49655d4d25b7fff3ab314ed82886b
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../manifests/cusparselt/redistrib_0.7.1.json | 35 ---------
 .../manifests/cusparselt/redistrib_0.8.1.json | 71 +++++++++++++++++++
 pkgs/top-level/cuda-packages.nix              |  6 +-
 3 files changed, 74 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cusparselt/redistrib_0.7.1.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cusparselt/redistrib_0.8.1.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cusparselt/redistrib_0.7.1.json b/pkgs/development/cuda-modules/_cuda/manifests/cusparselt/redistrib_0.7.1.json
deleted file mode 100644
index b9609bd4532a..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/cusparselt/redistrib_0.7.1.json
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-    "release_date": "2025-02-25",
-    "release_label": "0.7.1",
-    "release_product": "cusparselt",
-    "libcusparse_lt": {
-        "name": "NVIDIA cuSPARSELt",
-        "license": "cuSPARSELt",
-        "license_path": "libcusparse_lt/LICENSE.txt",
-        "version": "0.7.1.0",
-        "linux-x86_64": {
-            "relative_path": "libcusparse_lt/linux-x86_64/libcusparse_lt-linux-x86_64-0.7.1.0-archive.tar.xz",
-            "sha256": "a0d885837887c73e466a31b4e86aaae2b7d0cc9c5de0d40921dbe2a15dbd6a88",
-            "md5": "b2e5f3c9b9d69e1e0b55b16de33fdc6e",
-            "size": "353151840"
-        },
-        "linux-sbsa": {
-            "relative_path": "libcusparse_lt/linux-sbsa/libcusparse_lt-linux-sbsa-0.7.1.0-archive.tar.xz",
-            "sha256": "4a131d0a54728e53ba536b50bb65380603456f1656e7df8ee52e285618a0b57c",
-            "md5": "612a712c7da6e801ee773687e99af87e",
-            "size": "352406784"
-        },
-        "windows-x86_64": {
-            "relative_path": "libcusparse_lt/windows-x86_64/libcusparse_lt-windows-x86_64-0.7.1.0-archive.zip",
-            "sha256": "004bcb1b700c24ca8d60a8ddd2124640f61138a6c29914d2afaa0bfa0d0e3cf2",
-            "md5": "a1d8df8dc8ff4b3bd0e859f992f8f392",
-            "size": "268594665"
-        },
-        "linux-aarch64": {
-            "relative_path": "libcusparse_lt/linux-aarch64/libcusparse_lt-linux-aarch64-0.7.1.0-archive.tar.xz",
-            "sha256": "d3b0a660fd552e0bd9a4491b15299d968674833483d5f164cfea35e70646136c",
-            "md5": "54e3f3b28c94118991ce54ec38f531fb",
-            "size": "5494380"
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cusparselt/redistrib_0.8.1.json b/pkgs/development/cuda-modules/_cuda/manifests/cusparselt/redistrib_0.8.1.json
new file mode 100644
index 000000000000..c0e38e6acec8
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cusparselt/redistrib_0.8.1.json
@@ -0,0 +1,71 @@
+{
+    "release_date": "2025-09-04",
+    "release_label": "0.8.1",
+    "release_product": "cusparselt",
+    "libcusparse_lt": {
+        "name": "NVIDIA cuSPARSELt",
+        "license": "cuSPARSELt",
+        "license_path": "libcusparse_lt/LICENSE.txt",
+        "version": "0.8.1.1",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "libcusparse_lt/linux-x86_64/libcusparse_lt-linux-x86_64-0.8.1.1_cuda12-archive.tar.xz",
+                "sha256": "b34272e683e9f798435af05dc124657d1444cd0e13802c3d2f3152e31cd898a3",
+                "md5": "8e6d6454a2ac514c592f18fe7e77f84c",
+                "size": "311599728"
+            },
+            "cuda13": {
+                "relative_path": "libcusparse_lt/linux-x86_64/libcusparse_lt-linux-x86_64-0.8.1.1_cuda13-archive.tar.xz",
+                "sha256": "82dd3e5ebc199a27011f58857a80cd825e77bba634ab2286ba3d4e13115db89a",
+                "md5": "90e40a8bffe304d14578eb8f2173dee1",
+                "size": "317355908"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "libcusparse_lt/linux-sbsa/libcusparse_lt-linux-sbsa-0.8.1.1_cuda12-archive.tar.xz",
+                "sha256": "e87c2e1a8615aa588864915a05c42309869c96d4046b07a50a7a729af2c1ff22",
+                "md5": "504742ec72d48e75954d1a31e30aebcb",
+                "size": "310432728"
+            },
+            "cuda13": {
+                "relative_path": "libcusparse_lt/linux-sbsa/libcusparse_lt-linux-sbsa-0.8.1.1_cuda13-archive.tar.xz",
+                "sha256": "d3ce9fb25961540291c6dc6c7292a1ea7cb886590bf896fdc2564cb2a261a3de",
+                "md5": "032ce0fc1decdca18652ce3fcf05b14e",
+                "size": "425143780"
+            }
+        },
+        "windows-x86_64": {
+            "cuda12": {
+                "relative_path": "libcusparse_lt/windows-x86_64/libcusparse_lt-windows-x86_64-0.8.1.1_cuda12-archive.zip",
+                "sha256": "1a1a4be5c2da47e242d3fbab35b66077916aeb2b8175bc6a0a6691e11972951c",
+                "md5": "78f5c274b42ff56b1b74427d89372a14",
+                "size": "223735080"
+            },
+            "cuda13": {
+                "relative_path": "libcusparse_lt/windows-x86_64/libcusparse_lt-windows-x86_64-0.8.1.1_cuda13-archive.zip",
+                "sha256": "d83c3a9c34df98aa999e6a64278a36eb837b411af593d41fe74746a2915e379d",
+                "md5": "ece8942a85c1706547da6c11ed4e48b2",
+                "size": "156765306"
+            }
+        },
+        "linux-aarch64": {
+            "cuda12": {
+                "relative_path": "libcusparse_lt/linux-aarch64/libcusparse_lt-linux-aarch64-0.8.1.1_cuda12-archive.tar.xz",
+                "sha256": "5426a897c73a9b98a83c4e132d15abc63dc4a00f7e38266e7b82c42cd58a01e1",
+                "md5": "fffc61b32112a6c09046bfb3300c840f",
+                "size": "127531168"
+            },
+            "cuda13": {
+                "relative_path": "libcusparse_lt/linux-aarch64/libcusparse_lt-linux-aarch64-0.8.1.1_cuda13-archive.tar.xz",
+                "sha256": "0fcf5808f66c71f755b4a73af2e955292e4334fec6a851eea1ac2e20878602b7",
+                "md5": "eb6eb4a96f82ff42e0be38f8486fb5d7",
+                "size": "124707896"
+            }
+        }
+    }
+}
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index ffae58dc2322..7c46438bd2ba 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -37,7 +37,7 @@ in
     manifests = selectManifests {
       cuda = "12.8.1";
       cudnn = "9.13.0";
-      cusparselt = "0.7.1";
+      cusparselt = "0.8.1";
       cutensor = "2.2.0";
       tensorrt = if hasJetsonCudaCapability then "10.7.0" else "10.9.0";
     };
@@ -47,7 +47,7 @@ in
     manifests = selectManifests {
       cuda = "12.9.1";
       cudnn = "9.13.0";
-      cusparselt = "0.7.1";
+      cusparselt = "0.8.1";
       cutensor = "2.2.0";
       tensorrt = if hasJetsonCudaCapability then "10.7.0" else "10.9.0";
     };
@@ -57,7 +57,7 @@ in
     manifests = selectManifests {
       cuda = "13.0.2";
       cudnn = "9.13.0";
-      cusparselt = "0.7.1";
+      cusparselt = "0.8.1";
       cutensor = "2.2.0";
       tensorrt = if hasJetsonCudaCapability then "10.7.0" else "10.9.0";
     };
