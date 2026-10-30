From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] cudaPackages.nvpl: 26.5 -> 26.10
Date: Fri, 30 Oct 2026 20:00:33 +0000
Message-ID: <581112.patch.7a6b426f4466@nixpkgs.nixlore.dev>
In-Reply-To: <581112@nixpkgs.nixlore.dev>
References: <581112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581112/commits/7a6b426f446646abe2c14356636e5ae0f663f7bf
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://docs.nvidia.com/nvpl/latest/release_notes.html

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../_cuda/manifests/nvpl/redistrib_26.10.json | 101 ++++++++++++++++++
 .../_cuda/manifests/nvpl/redistrib_26.5.json  | 101 ------------------
 pkgs/top-level/cuda-packages.nix              |  16 +--
 3 files changed, 109 insertions(+), 109 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nvpl/redistrib_26.10.json
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nvpl/redistrib_26.5.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvpl/redistrib_26.10.json b/pkgs/development/cuda-modules/_cuda/manifests/nvpl/redistrib_26.10.json
new file mode 100644
index 000000000000..8ff23a6cd54f
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/nvpl/redistrib_26.10.json
@@ -0,0 +1,101 @@
+{
+    "release_date": "2026-10-28",
+    "release_label": "26.10",
+    "release_product": "nvpl",
+    "nvpl_blas": {
+        "name": "NVPL BLAS",
+        "license": "NVPL",
+        "license_path": "nvpl_blas/LICENSE.txt",
+        "version": "0.6.1",
+        "linux-sbsa": {
+            "relative_path": "nvpl_blas/linux-sbsa/nvpl_blas-linux-sbsa-0.6.1-archive.tar.xz",
+            "sha256": "5cd24a12f4f763499a3f7eef56810bdac019cc1f072e9583ca6dfbea6cdd2211",
+            "md5": "a59c5fd8730839d8dd03d209d6d643d8",
+            "size": "958072"
+        }
+    },
+    "nvpl_common": {
+        "name": "NVPL Common",
+        "license": "NVPL",
+        "license_path": "nvpl_common/LICENSE.txt",
+        "version": "0.3.6",
+        "linux-sbsa": {
+            "relative_path": "nvpl_common/linux-sbsa/nvpl_common-linux-sbsa-0.3.6-archive.tar.xz",
+            "sha256": "9438944a671489785416d4203e1e8cd9cb20ad1be7afc96d6d242bbcb6be1923",
+            "md5": "ec13d0093ab640502ba74198b90553ff",
+            "size": "9448"
+        }
+    },
+    "nvpl_fft": {
+        "name": "NVPL FFT",
+        "license": "NVPL",
+        "license_path": "nvpl_fft/LICENSE.txt",
+        "version": "0.6.1",
+        "linux-sbsa": {
+            "relative_path": "nvpl_fft/linux-sbsa/nvpl_fft-linux-sbsa-0.6.1-archive.tar.xz",
+            "sha256": "d80b74eb4d701354f2433d76279587862560bbf3cdfcc951b5d7d9d612c6e572",
+            "md5": "f33c5a11bc7474e1438f909915e3618b",
+            "size": "33805120"
+        }
+    },
+    "nvpl_lapack": {
+        "name": "NVPL LAPACK",
+        "license": "NVPL",
+        "license_path": "nvpl_lapack/LICENSE.txt",
+        "version": "0.4.1",
+        "linux-sbsa": {
+            "relative_path": "nvpl_lapack/linux-sbsa/nvpl_lapack-linux-sbsa-0.4.1-archive.tar.xz",
+            "sha256": "02fccfb0a08b29005843ce86d1ab38157cbc76ee43657494b844f16cef092203",
+            "md5": "20803e134f5f906e051518f523a4bcd9",
+            "size": "13973796"
+        }
+    },
+    "nvpl_rand": {
+        "name": "NVPL RAND",
+        "license": "NVPL",
+        "license_path": "nvpl_rand/LICENSE.txt",
+        "version": "0.6.0",
+        "linux-sbsa": {
+            "relative_path": "nvpl_rand/linux-sbsa/nvpl_rand-linux-sbsa-0.6.0-archive.tar.xz",
+            "sha256": "aa74a50e7c1254109297f1ea77e06ada1635666f2eeccdb12d58b1d958e1063c",
+            "md5": "f1a6f32ad9b5ac9e8ad6c52d8d64aca0",
+            "size": "33929728"
+        }
+    },
+    "nvpl_scalapack": {
+        "name": "NVPL SCALAPACK",
+        "license": "NVPL",
+        "license_path": "nvpl_scalapack/LICENSE.txt",
+        "version": "0.2.5",
+        "linux-sbsa": {
+            "relative_path": "nvpl_scalapack/linux-sbsa/nvpl_scalapack-linux-sbsa-0.2.5-archive.tar.xz",
+            "sha256": "2f1b575baa1b3411345c5802d5be0cc3098aa90f0f2ee6350a8e336dacac5a8c",
+            "md5": "841e2355722972b1655caf7060a63004",
+            "size": "4720276"
+        }
+    },
+    "nvpl_sparse": {
+        "name": "NVPL SPARSE",
+        "license": "NVPL",
+        "license_path": "nvpl_sparse/LICENSE.txt",
+        "version": "0.6.1.2",
+        "linux-sbsa": {
+            "relative_path": "nvpl_sparse/linux-sbsa/nvpl_sparse-linux-sbsa-0.6.1.2-archive.tar.xz",
+            "sha256": "5f4d44aa677edf2bcfd0d1f6aac06de664c0eda6d86bca5a4d9748012e901dd8",
+            "md5": "e0317b86c8d11e428d3482c62f5ba3c5",
+            "size": "1045336"
+        }
+    },
+    "nvpl_tensor": {
+        "name": "NVPL TENSOR",
+        "license": "NVPL",
+        "license_path": "nvpl_tensor/LICENSE.txt",
+        "version": "0.3.4",
+        "linux-sbsa": {
+            "relative_path": "nvpl_tensor/linux-sbsa/nvpl_tensor-linux-sbsa-0.3.4-archive.tar.xz",
+            "sha256": "9ba15be2c01e9bf3a3bca8bd5e64da7a0a86fdc2fd811aaa9108c07bdbbf7e93",
+            "md5": "57faab4fa4ad1e6e31561c9141112b55",
+            "size": "2801420"
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvpl/redistrib_26.5.json b/pkgs/development/cuda-modules/_cuda/manifests/nvpl/redistrib_26.5.json
deleted file mode 100644
index 59590029e61a..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/nvpl/redistrib_26.5.json
+++ /dev/null
@@ -1,101 +0,0 @@
-{
-    "release_date": "2026-05-28",
-    "release_label": "26.5",
-    "release_product": "nvpl",
-    "nvpl_blas": {
-        "name": "NVPL BLAS",
-        "license": "NVPL",
-        "license_path": "nvpl_blas/LICENSE.txt",
-        "version": "0.6.0",
-        "linux-sbsa": {
-            "relative_path": "nvpl_blas/linux-sbsa/nvpl_blas-linux-sbsa-0.6.0-archive.tar.xz",
-            "sha256": "f45da9dcd482f987a7da6bd5f8272813765edaae693a839e3211c02d4afd8aad",
-            "md5": "dfdc9f4d76edd8c9ead7a4d51e062fb9",
-            "size": "930356"
-        }
-    },
-    "nvpl_common": {
-        "name": "NVPL Common",
-        "license": "NVPL",
-        "license_path": "nvpl_common/LICENSE.txt",
-        "version": "0.3.5",
-        "linux-sbsa": {
-            "relative_path": "nvpl_common/linux-sbsa/nvpl_common-linux-sbsa-0.3.5-archive.tar.xz",
-            "sha256": "346d2137620114e7692bb78855a585d24bad300d77522f0f161e8c6e439c62e1",
-            "md5": "d1275087f7527df69a0074c92b222a3c",
-            "size": "9444"
-        }
-    },
-    "nvpl_fft": {
-        "name": "NVPL FFT",
-        "license": "NVPL",
-        "license_path": "nvpl_fft/LICENSE.txt",
-        "version": "0.6.0.1",
-        "linux-sbsa": {
-            "relative_path": "nvpl_fft/linux-sbsa/nvpl_fft-linux-sbsa-0.6.0.1-archive.tar.xz",
-            "sha256": "87ddf5f3aa5ecfd8bb4fee892ec3c12e475578b38885fbeb031b0b4fbd0e45c9",
-            "md5": "b8a9457e2e27e6eb7fc16eb58fd319fb",
-            "size": "33396404"
-        }
-    },
-    "nvpl_lapack": {
-        "name": "NVPL LAPACK",
-        "license": "NVPL",
-        "license_path": "nvpl_lapack/LICENSE.txt",
-        "version": "0.4.0.1",
-        "linux-sbsa": {
-            "relative_path": "nvpl_lapack/linux-sbsa/nvpl_lapack-linux-sbsa-0.4.0.1-archive.tar.xz",
-            "sha256": "2233a1502de4bc720671462b09a1123e3bb329d0e7f5759566d879e5f1071c20",
-            "md5": "9fcdb22a529988f54fe365183f01cd42",
-            "size": "13967196"
-        }
-    },
-    "nvpl_rand": {
-        "name": "NVPL RAND",
-        "license": "NVPL",
-        "license_path": "nvpl_rand/LICENSE.txt",
-        "version": "0.5.4",
-        "linux-sbsa": {
-            "relative_path": "nvpl_rand/linux-sbsa/nvpl_rand-linux-sbsa-0.5.4-archive.tar.xz",
-            "sha256": "84a0c27781a9495656ab31be165080dd0053632b76a526f495c6d6f8bedb9714",
-            "md5": "52b53a0f264546001f7d1b1997275dc7",
-            "size": "33982900"
-        }
-    },
-    "nvpl_scalapack": {
-        "name": "NVPL SCALAPACK",
-        "license": "NVPL",
-        "license_path": "nvpl_scalapack/LICENSE.txt",
-        "version": "0.2.4",
-        "linux-sbsa": {
-            "relative_path": "nvpl_scalapack/linux-sbsa/nvpl_scalapack-linux-sbsa-0.2.4-archive.tar.xz",
-            "sha256": "fc50f9eae51db7d46fc2bd0fb9350d2bf149b0fea7a48815236c145c299b43a8",
-            "md5": "12bd7fb1d7297d37eb83473c1d13ea35",
-            "size": "4730896"
-        }
-    },
-    "nvpl_sparse": {
-        "name": "NVPL SPARSE",
-        "license": "NVPL",
-        "license_path": "nvpl_sparse/LICENSE.txt",
-        "version": "0.6.0",
-        "linux-sbsa": {
-            "relative_path": "nvpl_sparse/linux-sbsa/nvpl_sparse-linux-sbsa-0.6.0-archive.tar.xz",
-            "sha256": "8bfae7bdba69fcfe85460f4a1e9259e4d958b70532a030839e00a3f1cbbba1db",
-            "md5": "cbba5633863b7d83e7150100906e00a4",
-            "size": "954684"
-        }
-    },
-    "nvpl_tensor": {
-        "name": "NVPL TENSOR",
-        "license": "NVPL",
-        "license_path": "nvpl_tensor/LICENSE.txt",
-        "version": "0.3.3",
-        "linux-sbsa": {
-            "relative_path": "nvpl_tensor/linux-sbsa/nvpl_tensor-linux-sbsa-0.3.3-archive.tar.xz",
-            "sha256": "efbd7ae929169f3fd94fb3aa57779004bb238ea55174aabae8dcf9b6441fd9ee",
-            "md5": "64f1bfe51bdf830497758bf48bdef50a",
-            "size": "2796768"
-        }
-    }
-}
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index dce8d38c5503..c2b4fb2d2f87 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -63,7 +63,7 @@ let
     nppplus = "0.10.0";
     nvcomp = "6.0.0";
     nvjpeg2000 = "0.12.0";
-    nvpl = "26.5";
+    nvpl = "26.10";
     nvtiff = "0.9.0";
     tensorrt =
       if hasJetsonCudaCapability then
@@ -88,7 +88,7 @@ let
     nppplus = "0.10.0";
     nvcomp = "6.0.0";
     nvjpeg2000 = "0.12.0";
-    nvpl = "26.5";
+    nvpl = "26.10";
     nvtiff = "0.9.0";
     tensorrt =
       if hasJetsonCudaCapability then
@@ -113,7 +113,7 @@ let
     nppplus = "0.10.0";
     nvcomp = "6.0.0";
     nvjpeg2000 = "0.12.0";
-    nvpl = "26.5";
+    nvpl = "26.10";
     nvtiff = "0.9.0";
     tensorrt =
       if hasJetsonCudaCapability then
@@ -138,7 +138,7 @@ let
     nppplus = "0.10.0";
     nvcomp = "6.0.0";
     nvjpeg2000 = "0.12.0";
-    nvpl = "26.5";
+    nvpl = "26.10";
     nvtiff = "0.9.0";
     tensorrt = if hasJetsonCudaCapability then "10.16.1" else "11.4.0";
   };
@@ -156,7 +156,7 @@ let
     nppplus = "0.10.0";
     nvcomp = "6.0.0";
     nvjpeg2000 = "0.12.0";
-    nvpl = "26.5";
+    nvpl = "26.10";
     nvtiff = "0.9.0";
     tensorrt = if hasJetsonCudaCapability then "10.16.1" else "11.4.0";
   };
@@ -175,7 +175,7 @@ let
     nppplus = "0.10.0";
     nvcomp = "6.0.0";
     nvjpeg2000 = "0.12.0";
-    nvpl = "26.5";
+    nvpl = "26.10";
     nvtiff = "0.9.0";
     tensorrt = if hasJetsonCudaCapability then "11.1.0" else "11.4.0";
   };
@@ -194,7 +194,7 @@ let
     nppplus = "0.10.0";
     nvcomp = "6.0.0";
     nvjpeg2000 = "0.12.0";
-    nvpl = "26.5";
+    nvpl = "26.10";
     nvtiff = "0.9.0";
     tensorrt = if hasJetsonCudaCapability then "11.1.0" else "11.4.0";
   };
@@ -213,7 +213,7 @@ let
     nppplus = "0.10.0";
     nvcomp = "6.0.0";
     nvjpeg2000 = "0.12.0";
-    nvpl = "26.5";
+    nvpl = "26.10";
     nvtiff = "0.9.0";
     tensorrt = if hasJetsonCudaCapability then "11.1.0" else "11.4.0";
   };
