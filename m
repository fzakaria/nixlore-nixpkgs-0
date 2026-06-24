From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cudaPackages.tensorrt: Add TensorRT 10.16.1 manifest
Date: Wed, 24 Jun 2026 22:44:09 +0000
Message-ID: <535095.patch.5d1bf94b7679@nixpkgs.nixlore.dev>
In-Reply-To: <535095@nixpkgs.nixlore.dev>
References: <535095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535095/commits/5d1bf94b7679af02c6ed8f06423e6d0df008ba6c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d3d755e8ed372991c373ac185487df09b7d6469)
---
 .../manifests/tensorrt/redistrib_10.16.1.json | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_10.16.1.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_10.16.1.json b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_10.16.1.json
new file mode 100644
index 000000000000..4421c6f9d2bf
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_10.16.1.json
@@ -0,0 +1,37 @@
+
+{
+    "release_date": "2026-04-07",
+    "release_label": "10.16.1",
+    "release_product": "tensorrt",
+    "tensorrt": {
+        "name": "NVIDIA TensorRT",
+        "license": "TensorRT",
+        "version": "10.16.1.11",
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+          "cuda13": {
+            "md5": "141f8346668152f5ae31b13d1280066d",
+            "relative_path": "tensorrt/10.16.1/tars/TensorRT-10.16.1.11.Linux.aarch64-gnu.cuda-13.2.tar.gz",
+            "sha256": "63ecfb16d2df932cc5c3f2a362ae6281919f565c5ca3a5e1299c95780e165c91",
+            "size": "5617960358"
+          }
+        },
+        "linux-x86_64": {
+          "cuda12": {
+            "md5": "df43a636866bc933c4794383ae9fd7bd",
+            "relative_path": "tensorrt/10.16.1/tars/TensorRT-10.16.1.11.Linux.x86_64-gnu.cuda-12.9.tar.gz",
+            "sha256": "48e64fc9231fe3aeaa18be13385b486ea7c7131dd64f09b54e5fcb051386f014",
+            "size": "8546982998"
+          },
+          "cuda13": {
+            "md5": "523a08f532cb88cad8384793df555221",
+            "relative_path": "tensorrt/10.16.1/tars/TensorRT-10.16.1.11.Linux.x86_64-gnu.cuda-13.2.tar.gz",
+            "sha256": "08334948c57c3bcf2de171ef4bd53d15f48a61a942b048abea12e32f892284e8",
+            "size": "7568035730"
+          }
+        }
+    }
+}
