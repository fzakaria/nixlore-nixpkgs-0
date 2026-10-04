From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/35] cudaPackages.libnvjpeg_2k: 0.9.0 -> 0.11.0
Date: Sun, 04 Oct 2026 14:24:40 +0000
Message-ID: <570160.patch.ec2927378b4d@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/ec2927378b4d58f4ec3348b38809eb6bbf09177b
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://docs.nvidia.com/cuda/nvjpeg2000/releasenotes.html

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../nvjpeg2000/redistrib_0.11.0.json          | 65 +++++++++++++++++++
 .../manifests/nvjpeg2000/redistrib_0.9.0.json | 35 ----------
 pkgs/top-level/cuda-packages.nix              | 16 ++---
 3 files changed, 73 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nvjpeg2000/redistrib_0.11.0.json
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nvjpeg2000/redistrib_0.9.0.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvjpeg2000/redistrib_0.11.0.json b/pkgs/development/cuda-modules/_cuda/manifests/nvjpeg2000/redistrib_0.11.0.json
new file mode 100644
index 000000000000..db4485757d6f
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/nvjpeg2000/redistrib_0.11.0.json
@@ -0,0 +1,65 @@
+{
+    "release_date": "2026-07-08",
+    "release_label": "0.11.0",
+    "release_product": "nvjpeg2000",
+    "libnvjpeg_2k": {
+        "name": "NVIDIA nvJPEG 2000",
+        "license": "nvJPEG 2K",
+        "license_path": "libnvjpeg_2k/LICENSE.txt",
+        "version": "0.11.0.51",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "libnvjpeg_2k/linux-x86_64/libnvjpeg_2k-linux-x86_64-0.11.0.51_cuda12-archive.tar.xz",
+                "sha256": "08b544cf39e4693516b0fab23793cebcc6937e8dbc1816b75b8cd0267577b973",
+                "md5": "b88f48ca2483c3e5a23990d01e252fc7",
+                "size": "10978540"
+            },
+            "cuda13": {
+                "relative_path": "libnvjpeg_2k/linux-x86_64/libnvjpeg_2k-linux-x86_64-0.11.0.51_cuda13-archive.tar.xz",
+                "sha256": "23eba41f33fc35018dc48db31ef72e35d711bb1280cdde34e62bcaa555047348",
+                "md5": "ff12b3a101dcdef5f190a0f92e4eade5",
+                "size": "4174160"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "libnvjpeg_2k/linux-sbsa/libnvjpeg_2k-linux-sbsa-0.11.0.51_cuda12-archive.tar.xz",
+                "sha256": "df7e998965ea7ff0ec3b355f31db0fb7b18423cbc0c3e2cd25da9e8a0e5fea2a",
+                "md5": "21f3fe8f1dbc1353d6ede7875811557e",
+                "size": "10893076"
+            },
+            "cuda13": {
+                "relative_path": "libnvjpeg_2k/linux-sbsa/libnvjpeg_2k-linux-sbsa-0.11.0.51_cuda13-archive.tar.xz",
+                "sha256": "b448efabbc3605dedd5570e4335ead5d31d82e3ad6aad627364419c5626bd5e4",
+                "md5": "430d57e3703abc9959a41d21425bd4d6",
+                "size": "4567476"
+            }
+        },
+        "windows-x86_64": {
+            "cuda12": {
+                "relative_path": "libnvjpeg_2k/windows-x86_64/libnvjpeg_2k-windows-x86_64-0.11.0.51_cuda12-archive.zip",
+                "sha256": "b6602a4cd0097a91b4080b9716a46098b9bec4752440e15fd6012a194be42535",
+                "md5": "0e1d0e4856e6607163ed0014f79fc050",
+                "size": "8773117"
+            },
+            "cuda13": {
+                "relative_path": "libnvjpeg_2k/windows-x86_64/libnvjpeg_2k-windows-x86_64-0.11.0.51_cuda13-archive.zip",
+                "sha256": "4219478a67f1810bafeef86fc09345a2f6a64db477af5590c35530ba94fd6d47",
+                "md5": "1a242139b337757bcb27c4a9511d0747",
+                "size": "3733743"
+            }
+        },
+        "linux-aarch64": {
+            "cuda12": {
+                "relative_path": "libnvjpeg_2k/linux-aarch64/libnvjpeg_2k-linux-aarch64-0.11.0.51_cuda12-archive.tar.xz",
+                "sha256": "4a534fcb34e188a8f021219d8f3a89a5ed79ae970ec75288a0b5f43f778e99ce",
+                "md5": "ac7cdc0c0487dfc9c8c6a57336aa9b66",
+                "size": "3699848"
+            }
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvjpeg2000/redistrib_0.9.0.json b/pkgs/development/cuda-modules/_cuda/manifests/nvjpeg2000/redistrib_0.9.0.json
deleted file mode 100644
index a611460cba67..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/nvjpeg2000/redistrib_0.9.0.json
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-    "release_date": "2025-08-05",
-    "release_label": "0.9.0",
-    "release_product": "nvjpeg2000",
-    "libnvjpeg_2k": {
-        "name": "NVIDIA nvJPEG 2000",
-        "license": "nvJPEG 2K",
-        "license_path": "libnvjpeg_2k/LICENSE.txt",
-        "version": "0.9.0.43",
-        "linux-x86_64": {
-            "relative_path": "libnvjpeg_2k/linux-x86_64/libnvjpeg_2k-linux-x86_64-0.9.0.43-archive.tar.xz",
-            "sha256": "1d26f62a7141e81c604342a610deb8ad8d10e1c08cb59598881dc201e59f21a3",
-            "md5": "88e231d23f60bfc0effc871ccf465b3a",
-            "size": "15407304"
-        },
-        "linux-sbsa": {
-            "relative_path": "libnvjpeg_2k/linux-sbsa/libnvjpeg_2k-linux-sbsa-0.9.0.43-archive.tar.xz",
-            "sha256": "03e37b8e0f2d67a1ee376e6ac54fa9d62284bbdbf9edf90ea7d0a05b4c45bce1",
-            "md5": "1b6b06ec71a67e1a70b15e379cd8c9ca",
-            "size": "15432332"
-        },
-        "windows-x86_64": {
-            "relative_path": "libnvjpeg_2k/windows-x86_64/libnvjpeg_2k-windows-x86_64-0.9.0.43-archive.zip",
-            "sha256": "272d409945cd1c00beaa7f5d4c8197139aa32394358ea76d83f2cd2b51faf0c7",
-            "md5": "6828d19ce79b943705e22d5cd4dbe6c4",
-            "size": "14206962"
-        },
-        "linux-aarch64": {
-            "relative_path": "libnvjpeg_2k/linux-aarch64/libnvjpeg_2k-linux-aarch64-0.9.0.43-archive.tar.xz",
-            "sha256": "b2285c1da026bd189e837800da2a26cb75ce45ccb23ea7e6ee65114b3dcee66c",
-            "md5": "608ef4eb15da8fda26b5b649c340855d",
-            "size": "5384888"
-        }
-    }
-}
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index ec4c467ab39d..f6a8ef5602f5 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -41,7 +41,7 @@ let
       cutensor = "2.8.1";
       nppplus = "0.10.0";
       nvcomp = "5.3.0";
-      nvjpeg2000 = "0.9.0";
+      nvjpeg2000 = "0.11.0";
       nvpl = "25.5";
       nvtiff = "0.5.1";
       tensorrt =
@@ -68,7 +68,7 @@ let
       cutensor = "2.8.1";
       nppplus = "0.10.0";
       nvcomp = "5.3.0";
-      nvjpeg2000 = "0.9.0";
+      nvjpeg2000 = "0.11.0";
       nvpl = "25.5";
       nvtiff = "0.5.1";
       tensorrt =
@@ -95,7 +95,7 @@ let
       cutensor = "2.8.1";
       nppplus = "0.10.0";
       nvcomp = "5.3.0";
-      nvjpeg2000 = "0.9.0";
+      nvjpeg2000 = "0.11.0";
       nvpl = "25.5";
       nvtiff = "0.5.1";
       tensorrt =
@@ -126,7 +126,7 @@ let
       cutensor = "2.8.1";
       nppplus = "0.10.0";
       nvcomp = "5.3.0";
-      nvjpeg2000 = "0.9.0";
+      nvjpeg2000 = "0.11.0";
       nvpl = "25.5";
       nvtiff = "0.5.1";
       tensorrt =
@@ -149,7 +149,7 @@ let
       cutensor = "2.8.1";
       nppplus = "0.10.0";
       nvcomp = "5.3.0";
-      nvjpeg2000 = "0.9.0";
+      nvjpeg2000 = "0.11.0";
       nvpl = "25.5";
       nvtiff = "0.5.1";
       tensorrt =
@@ -172,7 +172,7 @@ let
       cutensor = "2.8.1";
       nppplus = "0.10.0";
       nvcomp = "5.3.0";
-      nvjpeg2000 = "0.9.0";
+      nvjpeg2000 = "0.11.0";
       nvpl = "25.5";
       nvtiff = "0.5.1";
       tensorrt =
@@ -195,7 +195,7 @@ let
       cutensor = "2.8.1";
       nppplus = "0.10.0";
       nvcomp = "5.3.0";
-      nvjpeg2000 = "0.9.0";
+      nvjpeg2000 = "0.11.0";
       nvpl = "25.5";
       nvtiff = "0.5.1";
       tensorrt =
@@ -218,7 +218,7 @@ let
       cutensor = "2.8.1";
       nppplus = "0.10.0";
       nvcomp = "5.3.0";
-      nvjpeg2000 = "0.9.0";
+      nvjpeg2000 = "0.11.0";
       nvpl = "25.5";
       nvtiff = "0.5.1";
       tensorrt =
