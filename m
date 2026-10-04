From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/35] cudaPackages.nvpl: 25.5 -> 26.5
Date: Sun, 04 Oct 2026 14:24:42 +0000
Message-ID: <570160.patch.c98630b49c2f@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/c98630b49c2f6b6558793561a5958519098bc78a
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://docs.nvidia.com/nvpl/latest/release_notes.html

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../_cuda/manifests/nvpl/redistrib_25.5.json  | 101 ------------------
 .../_cuda/manifests/nvpl/redistrib_26.5.json  | 101 ++++++++++++++++++
 pkgs/top-level/cuda-packages.nix              |  16 +--
 3 files changed, 109 insertions(+), 109 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nvpl/redistrib_25.5.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nvpl/redistrib_26.5.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvpl/redistrib_25.5.json b/pkgs/development/cuda-modules/_cuda/manifests/nvpl/redistrib_25.5.json
deleted file mode 100644
index d7739f946a1c..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/nvpl/redistrib_25.5.json
+++ /dev/null
@@ -1,101 +0,0 @@
-{
-    "release_date": "2025-05-28",
-    "release_label": "25.5",
-    "release_product": "nvpl",
-    "nvpl_blas": {
-        "name": "NVPL BLAS",
-        "license": "NVPL",
-        "license_path": "nvpl_blas/LICENSE.txt",
-        "version": "0.4.1.1",
-        "linux-sbsa": {
-            "relative_path": "nvpl_blas/linux-sbsa/nvpl_blas-linux-sbsa-0.4.1.1-archive.tar.xz",
-            "sha256": "57704e2e211999c899bca26346b946b881b609554914245131b390410f7b93e8",
-            "md5": "9e2a95925dcb4bbe0ac337550f317272",
-            "size": "773716"
-        }
-    },
-    "nvpl_common": {
-        "name": "NVPL Common",
-        "license": "NVPL",
-        "license_path": "nvpl_common/LICENSE.txt",
-        "version": "0.3.3",
-        "linux-sbsa": {
-            "relative_path": "nvpl_common/linux-sbsa/nvpl_common-linux-sbsa-0.3.3-archive.tar.xz",
-            "sha256": "fe87ccd63817427c6c9b9e292447a4e8f256b9c9157065fba1a338719fa433c8",
-            "md5": "9ae9f3253461a0565bc3c01a07c50fe3",
-            "size": "9444"
-        }
-    },
-    "nvpl_fft": {
-        "name": "NVPL FFT",
-        "license": "NVPL",
-        "license_path": "nvpl_fft/LICENSE.txt",
-        "version": "0.4.2.1",
-        "linux-sbsa": {
-            "relative_path": "nvpl_fft/linux-sbsa/nvpl_fft-linux-sbsa-0.4.2.1-archive.tar.xz",
-            "sha256": "ebb9d98abc23ddee5c492e0bbf2c534570a38d7df1863a0630da2c6d7f5cca3d",
-            "md5": "211ec34eef6b023f7af8e1fc40ae4ad1",
-            "size": "24974464"
-        }
-    },
-    "nvpl_lapack": {
-        "name": "NVPL LAPACK",
-        "license": "NVPL",
-        "license_path": "nvpl_lapack/LICENSE.txt",
-        "version": "0.3.1.1",
-        "linux-sbsa": {
-            "relative_path": "nvpl_lapack/linux-sbsa/nvpl_lapack-linux-sbsa-0.3.1.1-archive.tar.xz",
-            "sha256": "f5b916aa36a8549946fc2262acebb082fe8c463bd1523a3c0cc2c93527231653",
-            "md5": "ec0616b0be4616ac7050807a872343a2",
-            "size": "4781368"
-        }
-    },
-    "nvpl_rand": {
-        "name": "NVPL RAND",
-        "license": "NVPL",
-        "license_path": "nvpl_rand/LICENSE.txt",
-        "version": "0.5.2",
-        "linux-sbsa": {
-            "relative_path": "nvpl_rand/linux-sbsa/nvpl_rand-linux-sbsa-0.5.2-archive.tar.xz",
-            "sha256": "1eb5c2a5e98390b2bc76c3218837916df64d33cce220169811e14ecead36933f",
-            "md5": "fe72dcf4600cbd85f7249e95ebbcd363",
-            "size": "34025772"
-        }
-    },
-    "nvpl_scalapack": {
-        "name": "NVPL SCALAPACK",
-        "license": "NVPL",
-        "license_path": "nvpl_scalapack/LICENSE.txt",
-        "version": "0.2.2",
-        "linux-sbsa": {
-            "relative_path": "nvpl_scalapack/linux-sbsa/nvpl_scalapack-linux-sbsa-0.2.2-archive.tar.xz",
-            "sha256": "20cf6c54a0352f2fb0060e6f5ef6b892c5d07a242f8aab31cd9bbceb58a7bd11",
-            "md5": "8e3e728e8587cc4698beb2ab7ce162d6",
-            "size": "4647440"
-        }
-    },
-    "nvpl_sparse": {
-        "name": "NVPL SPARSE",
-        "license": "NVPL",
-        "license_path": "nvpl_sparse/LICENSE.txt",
-        "version": "0.4.1",
-        "linux-sbsa": {
-            "relative_path": "nvpl_sparse/linux-sbsa/nvpl_sparse-linux-sbsa-0.4.1-archive.tar.xz",
-            "sha256": "fda868fe6619e94463a93efed1958e67588c607c170a4c658103a24295855e19",
-            "md5": "851080b3e56db9bf6fa37cea198bcb33",
-            "size": "556932"
-        }
-    },
-    "nvpl_tensor": {
-        "name": "NVPL TENSOR",
-        "license": "NVPL",
-        "license_path": "nvpl_tensor/LICENSE.txt",
-        "version": "0.3.1",
-        "linux-sbsa": {
-            "relative_path": "nvpl_tensor/linux-sbsa/nvpl_tensor-linux-sbsa-0.3.1-archive.tar.xz",
-            "sha256": "12e9293609b3726cf9e92c648f117412a98a5e54700c877518ec2991e51ab50f",
-            "md5": "613b9a05d867667deae31bfea26688e8",
-            "size": "2338804"
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvpl/redistrib_26.5.json b/pkgs/development/cuda-modules/_cuda/manifests/nvpl/redistrib_26.5.json
new file mode 100644
index 000000000000..59590029e61a
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/nvpl/redistrib_26.5.json
@@ -0,0 +1,101 @@
+{
+    "release_date": "2026-05-28",
+    "release_label": "26.5",
+    "release_product": "nvpl",
+    "nvpl_blas": {
+        "name": "NVPL BLAS",
+        "license": "NVPL",
+        "license_path": "nvpl_blas/LICENSE.txt",
+        "version": "0.6.0",
+        "linux-sbsa": {
+            "relative_path": "nvpl_blas/linux-sbsa/nvpl_blas-linux-sbsa-0.6.0-archive.tar.xz",
+            "sha256": "f45da9dcd482f987a7da6bd5f8272813765edaae693a839e3211c02d4afd8aad",
+            "md5": "dfdc9f4d76edd8c9ead7a4d51e062fb9",
+            "size": "930356"
+        }
+    },
+    "nvpl_common": {
+        "name": "NVPL Common",
+        "license": "NVPL",
+        "license_path": "nvpl_common/LICENSE.txt",
+        "version": "0.3.5",
+        "linux-sbsa": {
+            "relative_path": "nvpl_common/linux-sbsa/nvpl_common-linux-sbsa-0.3.5-archive.tar.xz",
+            "sha256": "346d2137620114e7692bb78855a585d24bad300d77522f0f161e8c6e439c62e1",
+            "md5": "d1275087f7527df69a0074c92b222a3c",
+            "size": "9444"
+        }
+    },
+    "nvpl_fft": {
+        "name": "NVPL FFT",
+        "license": "NVPL",
+        "license_path": "nvpl_fft/LICENSE.txt",
+        "version": "0.6.0.1",
+        "linux-sbsa": {
+            "relative_path": "nvpl_fft/linux-sbsa/nvpl_fft-linux-sbsa-0.6.0.1-archive.tar.xz",
+            "sha256": "87ddf5f3aa5ecfd8bb4fee892ec3c12e475578b38885fbeb031b0b4fbd0e45c9",
+            "md5": "b8a9457e2e27e6eb7fc16eb58fd319fb",
+            "size": "33396404"
+        }
+    },
+    "nvpl_lapack": {
+        "name": "NVPL LAPACK",
+        "license": "NVPL",
+        "license_path": "nvpl_lapack/LICENSE.txt",
+        "version": "0.4.0.1",
+        "linux-sbsa": {
+            "relative_path": "nvpl_lapack/linux-sbsa/nvpl_lapack-linux-sbsa-0.4.0.1-archive.tar.xz",
+            "sha256": "2233a1502de4bc720671462b09a1123e3bb329d0e7f5759566d879e5f1071c20",
+            "md5": "9fcdb22a529988f54fe365183f01cd42",
+            "size": "13967196"
+        }
+    },
+    "nvpl_rand": {
+        "name": "NVPL RAND",
+        "license": "NVPL",
+        "license_path": "nvpl_rand/LICENSE.txt",
+        "version": "0.5.4",
+        "linux-sbsa": {
+            "relative_path": "nvpl_rand/linux-sbsa/nvpl_rand-linux-sbsa-0.5.4-archive.tar.xz",
+            "sha256": "84a0c27781a9495656ab31be165080dd0053632b76a526f495c6d6f8bedb9714",
+            "md5": "52b53a0f264546001f7d1b1997275dc7",
+            "size": "33982900"
+        }
+    },
+    "nvpl_scalapack": {
+        "name": "NVPL SCALAPACK",
+        "license": "NVPL",
+        "license_path": "nvpl_scalapack/LICENSE.txt",
+        "version": "0.2.4",
+        "linux-sbsa": {
+            "relative_path": "nvpl_scalapack/linux-sbsa/nvpl_scalapack-linux-sbsa-0.2.4-archive.tar.xz",
+            "sha256": "fc50f9eae51db7d46fc2bd0fb9350d2bf149b0fea7a48815236c145c299b43a8",
+            "md5": "12bd7fb1d7297d37eb83473c1d13ea35",
+            "size": "4730896"
+        }
+    },
+    "nvpl_sparse": {
+        "name": "NVPL SPARSE",
+        "license": "NVPL",
+        "license_path": "nvpl_sparse/LICENSE.txt",
+        "version": "0.6.0",
+        "linux-sbsa": {
+            "relative_path": "nvpl_sparse/linux-sbsa/nvpl_sparse-linux-sbsa-0.6.0-archive.tar.xz",
+            "sha256": "8bfae7bdba69fcfe85460f4a1e9259e4d958b70532a030839e00a3f1cbbba1db",
+            "md5": "cbba5633863b7d83e7150100906e00a4",
+            "size": "954684"
+        }
+    },
+    "nvpl_tensor": {
+        "name": "NVPL TENSOR",
+        "license": "NVPL",
+        "license_path": "nvpl_tensor/LICENSE.txt",
+        "version": "0.3.3",
+        "linux-sbsa": {
+            "relative_path": "nvpl_tensor/linux-sbsa/nvpl_tensor-linux-sbsa-0.3.3-archive.tar.xz",
+            "sha256": "efbd7ae929169f3fd94fb3aa57779004bb238ea55174aabae8dcf9b6441fd9ee",
+            "md5": "64f1bfe51bdf830497758bf48bdef50a",
+            "size": "2796768"
+        }
+    }
+}
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index b058f816a1cd..032e919ab5d8 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -42,7 +42,7 @@ let
       nppplus = "0.10.0";
       nvcomp = "5.3.0";
       nvjpeg2000 = "0.11.0";
-      nvpl = "25.5";
+      nvpl = "26.5";
       nvtiff = "0.8.0";
       tensorrt =
         if hasJetsonCudaCapability then
@@ -69,7 +69,7 @@ let
       nppplus = "0.10.0";
       nvcomp = "5.3.0";
       nvjpeg2000 = "0.11.0";
-      nvpl = "25.5";
+      nvpl = "26.5";
       nvtiff = "0.8.0";
       tensorrt =
         if hasJetsonCudaCapability then
@@ -96,7 +96,7 @@ let
       nppplus = "0.10.0";
       nvcomp = "5.3.0";
       nvjpeg2000 = "0.11.0";
-      nvpl = "25.5";
+      nvpl = "26.5";
       nvtiff = "0.8.0";
       tensorrt =
         if hasJetsonCudaCapability then
@@ -127,7 +127,7 @@ let
       nppplus = "0.10.0";
       nvcomp = "5.3.0";
       nvjpeg2000 = "0.11.0";
-      nvpl = "25.5";
+      nvpl = "26.5";
       nvtiff = "0.8.0";
       tensorrt =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "10.7.0" else "10.16.1";
@@ -150,7 +150,7 @@ let
       nppplus = "0.10.0";
       nvcomp = "5.3.0";
       nvjpeg2000 = "0.11.0";
-      nvpl = "25.5";
+      nvpl = "26.5";
       nvtiff = "0.8.0";
       tensorrt =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "10.7.0" else "10.16.1";
@@ -173,7 +173,7 @@ let
       nppplus = "0.10.0";
       nvcomp = "5.3.0";
       nvjpeg2000 = "0.11.0";
-      nvpl = "25.5";
+      nvpl = "26.5";
       nvtiff = "0.8.0";
       tensorrt =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "10.7.0" else "10.16.1";
@@ -196,7 +196,7 @@ let
       nppplus = "0.10.0";
       nvcomp = "5.3.0";
       nvjpeg2000 = "0.11.0";
-      nvpl = "25.5";
+      nvpl = "26.5";
       nvtiff = "0.8.0";
       tensorrt =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "10.7.0" else "10.16.1";
@@ -219,7 +219,7 @@ let
       nppplus = "0.10.0";
       nvcomp = "5.3.0";
       nvjpeg2000 = "0.11.0";
-      nvpl = "25.5";
+      nvpl = "26.5";
       nvtiff = "0.8.0";
       tensorrt =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "10.7.0" else "10.16.1";
