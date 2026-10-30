From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] cudaPackages.libnvjpeg_2k: 0.11.0 -> 0.12.0
Date: Fri, 30 Oct 2026 20:00:31 +0000
Message-ID: <581112.patch.916c798edc17@nixpkgs.nixlore.dev>
In-Reply-To: <581112@nixpkgs.nixlore.dev>
References: <581112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581112/commits/916c798edc17ffbac760bc80b2a4d4edf4ecbacf
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://docs.nvidia.com/cuda/nvjpeg2000/releasenotes.html

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../nvjpeg2000/redistrib_0.11.0.json          | 65 -------------------
 .../nvjpeg2000/redistrib_0.12.0.json          | 65 +++++++++++++++++++
 pkgs/top-level/cuda-packages.nix              | 16 ++---
 3 files changed, 73 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nvjpeg2000/redistrib_0.11.0.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nvjpeg2000/redistrib_0.12.0.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvjpeg2000/redistrib_0.11.0.json b/pkgs/development/cuda-modules/_cuda/manifests/nvjpeg2000/redistrib_0.11.0.json
deleted file mode 100644
index db4485757d6f..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/nvjpeg2000/redistrib_0.11.0.json
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-    "release_date": "2026-07-08",
-    "release_label": "0.11.0",
-    "release_product": "nvjpeg2000",
-    "libnvjpeg_2k": {
-        "name": "NVIDIA nvJPEG 2000",
-        "license": "nvJPEG 2K",
-        "license_path": "libnvjpeg_2k/LICENSE.txt",
-        "version": "0.11.0.51",
-        "linux-x86_64": {
-            "cuda12": {
-                "relative_path": "libnvjpeg_2k/linux-x86_64/libnvjpeg_2k-linux-x86_64-0.11.0.51_cuda12-archive.tar.xz",
-                "sha256": "08b544cf39e4693516b0fab23793cebcc6937e8dbc1816b75b8cd0267577b973",
-                "md5": "b88f48ca2483c3e5a23990d01e252fc7",
-                "size": "10978540"
-            },
-            "cuda13": {
-                "relative_path": "libnvjpeg_2k/linux-x86_64/libnvjpeg_2k-linux-x86_64-0.11.0.51_cuda13-archive.tar.xz",
-                "sha256": "23eba41f33fc35018dc48db31ef72e35d711bb1280cdde34e62bcaa555047348",
-                "md5": "ff12b3a101dcdef5f190a0f92e4eade5",
-                "size": "4174160"
-            }
-        },
-        "cuda_variant": [
-            "12",
-            "13"
-        ],
-        "linux-sbsa": {
-            "cuda12": {
-                "relative_path": "libnvjpeg_2k/linux-sbsa/libnvjpeg_2k-linux-sbsa-0.11.0.51_cuda12-archive.tar.xz",
-                "sha256": "df7e998965ea7ff0ec3b355f31db0fb7b18423cbc0c3e2cd25da9e8a0e5fea2a",
-                "md5": "21f3fe8f1dbc1353d6ede7875811557e",
-                "size": "10893076"
-            },
-            "cuda13": {
-                "relative_path": "libnvjpeg_2k/linux-sbsa/libnvjpeg_2k-linux-sbsa-0.11.0.51_cuda13-archive.tar.xz",
-                "sha256": "b448efabbc3605dedd5570e4335ead5d31d82e3ad6aad627364419c5626bd5e4",
-                "md5": "430d57e3703abc9959a41d21425bd4d6",
-                "size": "4567476"
-            }
-        },
-        "windows-x86_64": {
-            "cuda12": {
-                "relative_path": "libnvjpeg_2k/windows-x86_64/libnvjpeg_2k-windows-x86_64-0.11.0.51_cuda12-archive.zip",
-                "sha256": "b6602a4cd0097a91b4080b9716a46098b9bec4752440e15fd6012a194be42535",
-                "md5": "0e1d0e4856e6607163ed0014f79fc050",
-                "size": "8773117"
-            },
-            "cuda13": {
-                "relative_path": "libnvjpeg_2k/windows-x86_64/libnvjpeg_2k-windows-x86_64-0.11.0.51_cuda13-archive.zip",
-                "sha256": "4219478a67f1810bafeef86fc09345a2f6a64db477af5590c35530ba94fd6d47",
-                "md5": "1a242139b337757bcb27c4a9511d0747",
-                "size": "3733743"
-            }
-        },
-        "linux-aarch64": {
-            "cuda12": {
-                "relative_path": "libnvjpeg_2k/linux-aarch64/libnvjpeg_2k-linux-aarch64-0.11.0.51_cuda12-archive.tar.xz",
-                "sha256": "4a534fcb34e188a8f021219d8f3a89a5ed79ae970ec75288a0b5f43f778e99ce",
-                "md5": "ac7cdc0c0487dfc9c8c6a57336aa9b66",
-                "size": "3699848"
-            }
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvjpeg2000/redistrib_0.12.0.json b/pkgs/development/cuda-modules/_cuda/manifests/nvjpeg2000/redistrib_0.12.0.json
new file mode 100644
index 000000000000..e3398a3e9b5f
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/nvjpeg2000/redistrib_0.12.0.json
@@ -0,0 +1,65 @@
+{
+    "release_date": "2026-10-28",
+    "release_label": "0.12.0",
+    "release_product": "nvjpeg2000",
+    "libnvjpeg_2k": {
+        "name": "NVIDIA nvJPEG 2000",
+        "license": "nvJPEG 2K",
+        "license_path": "libnvjpeg_2k/LICENSE.txt",
+        "version": "0.12.0.58",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "libnvjpeg_2k/linux-x86_64/libnvjpeg_2k-linux-x86_64-0.12.0.58_cuda12-archive.tar.xz",
+                "sha256": "4fa571310cfd3a53c38bfad00da983e495422fb15d8376445bc0a28d5283ddb3",
+                "md5": "236885f68c6dee8a7d51f324987e90c2",
+                "size": "11114136"
+            },
+            "cuda13": {
+                "relative_path": "libnvjpeg_2k/linux-x86_64/libnvjpeg_2k-linux-x86_64-0.12.0.58_cuda13-archive.tar.xz",
+                "sha256": "6536c8ad151394c3cdb4f35a24cc93d092934796c0900f848607d44432cc11de",
+                "md5": "d099cadd9d562ba977d16d074ba0b8d6",
+                "size": "4129852"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "libnvjpeg_2k/linux-sbsa/libnvjpeg_2k-linux-sbsa-0.12.0.58_cuda12-archive.tar.xz",
+                "sha256": "b779f804a51ba641c17d49bc4d1c0e7aa4da95d540ee45e034640b7b2b660f21",
+                "md5": "915114bb5aec738a6beeda147acec869",
+                "size": "11105464"
+            },
+            "cuda13": {
+                "relative_path": "libnvjpeg_2k/linux-sbsa/libnvjpeg_2k-linux-sbsa-0.12.0.58_cuda13-archive.tar.xz",
+                "sha256": "a95330b69ac66ffeee1dd2a209c12a37074152a81660b850fb8d5fe4abfc2e82",
+                "md5": "05cfb61deb8c1f0a32158f9095de07b2",
+                "size": "4480384"
+            }
+        },
+        "windows-x86_64": {
+            "cuda12": {
+                "relative_path": "libnvjpeg_2k/windows-x86_64/libnvjpeg_2k-windows-x86_64-0.12.0.58_cuda12-archive.zip",
+                "sha256": "8a4dc41d951f9d0503a97442d5ba661ca516668501349713e6c880a93a591b5f",
+                "md5": "7f18cc92a0bba2b8395cc88f28473e82",
+                "size": "9053012"
+            },
+            "cuda13": {
+                "relative_path": "libnvjpeg_2k/windows-x86_64/libnvjpeg_2k-windows-x86_64-0.12.0.58_cuda13-archive.zip",
+                "sha256": "5b997b560a03a176b4ac0c76a8f3debfc770e948abf9926ed9a30b845a7c5d50",
+                "md5": "f94f4c541e4ea9d6a8420d35cb3d22b9",
+                "size": "3699482"
+            }
+        },
+        "linux-aarch64": {
+            "cuda12": {
+                "relative_path": "libnvjpeg_2k/linux-aarch64/libnvjpeg_2k-linux-aarch64-0.12.0.58_cuda12-archive.tar.xz",
+                "sha256": "f80b4feef67d476f89d47bca69211d1862afb14ad2b73d29b980ae0edfa7a6d4",
+                "md5": "b6e6345993a929e7b02699c78f846e01",
+                "size": "3334380"
+            }
+        }
+    }
+}
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 2b922529f443..3aaee714be18 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -62,7 +62,7 @@ let
     cutensor = "2.8.1";
     nppplus = "0.10.0";
     nvcomp = "6.0.0";
-    nvjpeg2000 = "0.11.0";
+    nvjpeg2000 = "0.12.0";
     nvpl = "26.5";
     nvtiff = "0.8.0";
     tensorrt =
@@ -87,7 +87,7 @@ let
     cutensor = "2.8.1";
     nppplus = "0.10.0";
     nvcomp = "6.0.0";
-    nvjpeg2000 = "0.11.0";
+    nvjpeg2000 = "0.12.0";
     nvpl = "26.5";
     nvtiff = "0.8.0";
     tensorrt =
@@ -112,7 +112,7 @@ let
     cutensor = "2.8.1";
     nppplus = "0.10.0";
     nvcomp = "6.0.0";
-    nvjpeg2000 = "0.11.0";
+    nvjpeg2000 = "0.12.0";
     nvpl = "26.5";
     nvtiff = "0.8.0";
     tensorrt =
@@ -137,7 +137,7 @@ let
     cutensor = "2.8.1";
     nppplus = "0.10.0";
     nvcomp = "6.0.0";
-    nvjpeg2000 = "0.11.0";
+    nvjpeg2000 = "0.12.0";
     nvpl = "26.5";
     nvtiff = "0.8.0";
     tensorrt = if hasJetsonCudaCapability then "10.16.1" else "11.4.0";
@@ -155,7 +155,7 @@ let
     cutensor = "2.8.1";
     nppplus = "0.10.0";
     nvcomp = "6.0.0";
-    nvjpeg2000 = "0.11.0";
+    nvjpeg2000 = "0.12.0";
     nvpl = "26.5";
     nvtiff = "0.8.0";
     tensorrt = if hasJetsonCudaCapability then "10.16.1" else "11.4.0";
@@ -174,7 +174,7 @@ let
     cutensor = "2.8.1";
     nppplus = "0.10.0";
     nvcomp = "6.0.0";
-    nvjpeg2000 = "0.11.0";
+    nvjpeg2000 = "0.12.0";
     nvpl = "26.5";
     nvtiff = "0.8.0";
     tensorrt = if hasJetsonCudaCapability then "11.1.0" else "11.4.0";
@@ -193,7 +193,7 @@ let
     cutensor = "2.8.1";
     nppplus = "0.10.0";
     nvcomp = "6.0.0";
-    nvjpeg2000 = "0.11.0";
+    nvjpeg2000 = "0.12.0";
     nvpl = "26.5";
     nvtiff = "0.8.0";
     tensorrt = if hasJetsonCudaCapability then "11.1.0" else "11.4.0";
@@ -212,7 +212,7 @@ let
     cutensor = "2.8.1";
     nppplus = "0.10.0";
     nvcomp = "6.0.0";
-    nvjpeg2000 = "0.11.0";
+    nvjpeg2000 = "0.12.0";
     nvpl = "26.5";
     nvtiff = "0.8.0";
     tensorrt = if hasJetsonCudaCapability then "11.1.0" else "11.4.0";
