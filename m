From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/35] cudaPackages.nvcomp: 5.0.0.6 -> 5.3.0
Date: Sun, 04 Oct 2026 14:24:39 +0000
Message-ID: <570160.patch.41d1e2f31a65@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/41d1e2f31a650ca7d23bf2245be3a97ff3f93909
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://docs.nvidia.com/cuda/nvcomp/release_notes.html

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manifests/nvcomp/redistrib_5.0.0.6.json   | 76 -------------------
 .../manifests/nvcomp/redistrib_5.3.0.json     | 57 ++++++++++++++
 pkgs/top-level/cuda-packages.nix              | 16 ++--
 3 files changed, 65 insertions(+), 84 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nvcomp/redistrib_5.0.0.6.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nvcomp/redistrib_5.3.0.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvcomp/redistrib_5.0.0.6.json b/pkgs/development/cuda-modules/_cuda/manifests/nvcomp/redistrib_5.0.0.6.json
deleted file mode 100644
index d5976c02450a..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/nvcomp/redistrib_5.0.0.6.json
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-    "release_date": "2025-08-04",
-    "release_label": "5.0.0.6",
-    "release_product": "nvcomp",
-    "nvcomp": {
-        "name": "NVIDIA nvCOMP library",
-        "license": "nvCOMP library",
-        "license_path": "nvcomp/LICENSE.txt",
-        "version": "5.0.0.6",
-        "linux-x86_64": {
-            "cuda11": {
-                "relative_path": "nvcomp/linux-x86_64/nvcomp-linux-x86_64-5.0.0.6_cuda11-archive.tar.xz",
-                "sha256": "64f5f7cc622f36006c503ee5a3f9d730b5c6cc49e4fab0fc0507c1272d5efa7b",
-                "md5": "e7fcc75a1ed5c056211948c896dccf62",
-                "size": "21128508"
-            },
-            "cuda12": {
-                "relative_path": "nvcomp/linux-x86_64/nvcomp-linux-x86_64-5.0.0.6_cuda12-archive.tar.xz",
-                "sha256": "40ac1d5f8c0a2719f11b21a4d31b6050343607dffd1401d1fe9a154800b56e46",
-                "md5": "58436c6eb41b7a317ddf9131bfe7f92b",
-                "size": "40211608"
-            },
-            "cuda13": {
-                "relative_path": "nvcomp/linux-x86_64/nvcomp-linux-x86_64-5.0.0.6_cuda13-archive.tar.xz",
-                "sha256": "4166e7c3825fa90139d50042154438ba06ea493985aeb7968fc1ad0d5fa5a22a",
-                "md5": "abb06ec210645ce491d66fdf26f89a35",
-                "size": "37072544"
-            }
-        },
-        "cuda_variant": [
-            "11",
-            "12",
-            "13"
-        ],
-        "linux-sbsa": {
-            "cuda11": {
-                "relative_path": "nvcomp/linux-sbsa/nvcomp-linux-sbsa-5.0.0.6_cuda11-archive.tar.xz",
-                "sha256": "e98a20570e56ad94709c5014960c9f1fa9b4b5a7eb132dede85dd8ffd6c5f3f8",
-                "md5": "d80c48f270668e50e61e718b13643080",
-                "size": "21312128"
-            },
-            "cuda12": {
-                "relative_path": "nvcomp/linux-sbsa/nvcomp-linux-sbsa-5.0.0.6_cuda12-archive.tar.xz",
-                "sha256": "e57e658e35f6b266399ca2286e9439e5e9c9f3db907a718c55a07e6338b1c5bf",
-                "md5": "a32f79f2cef263a7b304d681a3076af5",
-                "size": "40157632"
-            },
-            "cuda13": {
-                "relative_path": "nvcomp/linux-sbsa/nvcomp-linux-sbsa-5.0.0.6_cuda13-archive.tar.xz",
-                "sha256": "26f6189f302affba7a3df726164a809aa7a5118560283627bbaa9aaa860cbc96",
-                "md5": "57c04016e2506a63947e5ccedb3a0be3",
-                "size": "37327100"
-            }
-        },
-        "windows-x86_64": {
-            "cuda11": {
-                "relative_path": "nvcomp/windows-x86_64/nvcomp-windows-x86_64-5.0.0.6_cuda11-archive.zip",
-                "sha256": "5c2e1ee55398f47d28806eb7c53aca33b9e22d6d5b3acec86bbc4253c7e6d1d3",
-                "md5": "40e5c7250ad930aeb1e34d5e01f3ada1",
-                "size": "38916070"
-            },
-            "cuda12": {
-                "relative_path": "nvcomp/windows-x86_64/nvcomp-windows-x86_64-5.0.0.6_cuda12-archive.zip",
-                "sha256": "d851077cf6ebaea21a548c4e55db45f0dd45271e35e7cffda7dd9917603ab8d4",
-                "md5": "da94be1539cf0f709bf9cd2b6881ebd1",
-                "size": "61092352"
-            },
-            "cuda13": {
-                "relative_path": "nvcomp/windows-x86_64/nvcomp-windows-x86_64-5.0.0.6_cuda13-archive.zip",
-                "sha256": "d7d1397a438f6d16dbe9989a72ffcf9e7935f17c836316dd98403929c09c585a",
-                "md5": "b3195c7bbe9775a9ddcaea1c1f43664e",
-                "size": "43017930"
-            }
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvcomp/redistrib_5.3.0.json b/pkgs/development/cuda-modules/_cuda/manifests/nvcomp/redistrib_5.3.0.json
new file mode 100644
index 000000000000..42ef1333c7c9
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/nvcomp/redistrib_5.3.0.json
@@ -0,0 +1,57 @@
+{
+    "release_date": "2026-07-14",
+    "release_label": "5.3.0",
+    "release_product": "nvcomp",
+    "nvcomp": {
+        "version": "5.3.0.16",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "nvcomp/linux-x86_64/nvcomp-linux-x86_64-5.3.0.16_cuda12-archive.tar.xz",
+                "sha256": "1def6bb0fa51d8ea3fe0c43ae1c58df2f63808ced7444267e14245583ec23f6f",
+                "md5": "a87829a014089f7201bd1a84f6bb2888",
+                "size": "54327468"
+            },
+            "cuda13": {
+                "relative_path": "nvcomp/linux-x86_64/nvcomp-linux-x86_64-5.3.0.16_cuda13-archive.tar.xz",
+                "sha256": "2c36f5af63c37e4afe13d14f912e84130e6a05f07b066547b3e028c4ca54c866",
+                "md5": "f78f5a98b24baff58e0c98487221e155",
+                "size": "46696884"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "nvcomp/linux-sbsa/nvcomp-linux-sbsa-5.3.0.16_cuda12-archive.tar.xz",
+                "sha256": "1c982830d3c0c4b9e6fc55822cfe4f26b56347ddfa29725ee14e1605291bf772",
+                "md5": "b5a2684579a5184a1bfe269bce72a27c",
+                "size": "53616944"
+            },
+            "cuda13": {
+                "relative_path": "nvcomp/linux-sbsa/nvcomp-linux-sbsa-5.3.0.16_cuda13-archive.tar.xz",
+                "sha256": "d0b42d81db2eed6725058359e6eb287b5d4748dcccc95c93f337bce15fc8c3bf",
+                "md5": "c50c53d76ab07686a86c387953b8db4e",
+                "size": "46521748"
+            }
+        },
+        "name": "NVIDIA nvCOMP library",
+        "license": "nvCOMP library",
+        "license_path": "nvcomp/LICENSE.txt",
+        "windows-x86_64": {
+            "cuda12": {
+                "relative_path": "nvcomp/windows-x86_64/nvcomp-windows-x86_64-5.3.0.16_cuda12-archive.zip",
+                "sha256": "8549b0815770dcbf4d8496dc988fc118f9b9eb58e99a1f74b5b8f31b0e452151",
+                "md5": "d93f44cbee8b27a06fa3a5137c30a8ae",
+                "size": "66899053"
+            },
+            "cuda13": {
+                "relative_path": "nvcomp/windows-x86_64/nvcomp-windows-x86_64-5.3.0.16_cuda13-archive.zip",
+                "sha256": "f5d8573d6dd48f40c394d19a26bb96fc3b94cd3a6f74fff43dd32e6df141c70d",
+                "md5": "7b3cdff063b2258564764f9fa3bcfaf3",
+                "size": "47340769"
+            }
+        }
+    }
+}
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 4b7e1c8cc555..ec4c467ab39d 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -40,7 +40,7 @@ let
       cusparselt = "0.6.3";
       cutensor = "2.8.1";
       nppplus = "0.10.0";
-      nvcomp = "5.0.0.6";
+      nvcomp = "5.3.0";
       nvjpeg2000 = "0.9.0";
       nvpl = "25.5";
       nvtiff = "0.5.1";
@@ -67,7 +67,7 @@ let
       cusparselt = "0.8.1";
       cutensor = "2.8.1";
       nppplus = "0.10.0";
-      nvcomp = "5.0.0.6";
+      nvcomp = "5.3.0";
       nvjpeg2000 = "0.9.0";
       nvpl = "25.5";
       nvtiff = "0.5.1";
@@ -94,7 +94,7 @@ let
       cusparselt = "0.8.1";
       cutensor = "2.8.1";
       nppplus = "0.10.0";
-      nvcomp = "5.0.0.6";
+      nvcomp = "5.3.0";
       nvjpeg2000 = "0.9.0";
       nvpl = "25.5";
       nvtiff = "0.5.1";
@@ -125,7 +125,7 @@ let
       cusparselt = "0.10.0";
       cutensor = "2.8.1";
       nppplus = "0.10.0";
-      nvcomp = "5.0.0.6";
+      nvcomp = "5.3.0";
       nvjpeg2000 = "0.9.0";
       nvpl = "25.5";
       nvtiff = "0.5.1";
@@ -148,7 +148,7 @@ let
       cusparselt = "0.10.0";
       cutensor = "2.8.1";
       nppplus = "0.10.0";
-      nvcomp = "5.0.0.6";
+      nvcomp = "5.3.0";
       nvjpeg2000 = "0.9.0";
       nvpl = "25.5";
       nvtiff = "0.5.1";
@@ -171,7 +171,7 @@ let
       cusparselt = "0.10.0";
       cutensor = "2.8.1";
       nppplus = "0.10.0";
-      nvcomp = "5.0.0.6";
+      nvcomp = "5.3.0";
       nvjpeg2000 = "0.9.0";
       nvpl = "25.5";
       nvtiff = "0.5.1";
@@ -194,7 +194,7 @@ let
       cusparselt = "0.10.0";
       cutensor = "2.8.1";
       nppplus = "0.10.0";
-      nvcomp = "5.0.0.6";
+      nvcomp = "5.3.0";
       nvjpeg2000 = "0.9.0";
       nvpl = "25.5";
       nvtiff = "0.5.1";
@@ -217,7 +217,7 @@ let
       cusparselt = "0.10.0";
       cutensor = "2.8.1";
       nppplus = "0.10.0";
-      nvcomp = "5.0.0.6";
+      nvcomp = "5.3.0";
       nvjpeg2000 = "0.9.0";
       nvpl = "25.5";
       nvtiff = "0.5.1";
