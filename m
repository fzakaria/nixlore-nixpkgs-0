From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] _cuda.manifests.tensorrt: use full manifests from nixos-cuda/cuda-legacy
Date: Fri, 28 Nov 2025 14:29:20 +0000
Message-ID: <465955.patch.5ae37d421782@nixpkgs.nixlore.dev>
In-Reply-To: <465955@nixpkgs.nixlore.dev>
References: <465955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465955/commits/5ae37d421782363d26b28de3daf43d9c017b84bc
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
(cherry picked from commit a8c0e03e8b025826826768b7c2fb1f066217b308)
---
 .../_cuda/manifests/tensorrt/redistrib_10.7.0.json         | 7 +++++++
 .../_cuda/manifests/tensorrt/redistrib_10.9.0.json         | 7 +++++++
 2 files changed, 14 insertions(+)

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_10.7.0.json b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_10.7.0.json
index 58c70ca39332..d463b6429ca4 100644
--- a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_10.7.0.json
+++ b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_10.7.0.json
@@ -7,6 +7,7 @@
         "license": "TensorRT",
         "version": "10.7.0.23",
         "cuda_variant": [
+            "11",
             "12"
         ],
         "linux-aarch64": {
@@ -26,6 +27,12 @@
             }
         },
         "linux-x86_64": {
+            "cuda11": {
+                "md5": "6adf7d02aae9105abb6bf3b4c1ce89f4",
+                "relative_path": "tensorrt/10.7.0/tars/TensorRT-10.7.0.23.Linux.x86_64-gnu.cuda-11.8.tar.gz",
+                "sha256": "958e1c32b48e41d1c48bdc94363450e14f996ca9de0e205ccee65af319eea2c0",
+                "size": "4341092411"
+            },
             "cuda12": {
                 "md5": "925c98fbe9abe82058814159727732a2",
                 "relative_path": "tensorrt/10.7.0/tars/TensorRT-10.7.0.23.Linux.x86_64-gnu.cuda-12.6.tar.gz",
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_10.9.0.json b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_10.9.0.json
index 083119406e07..ecf90cbf4328 100644
--- a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_10.9.0.json
+++ b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_10.9.0.json
@@ -7,6 +7,7 @@
         "license": "TensorRT",
         "version": "10.9.0.34",
         "cuda_variant": [
+            "11",
             "12"
         ],
         "linux-sbsa": {
@@ -18,6 +19,12 @@
             }
         },
         "linux-x86_64": {
+            "cuda11": {
+                "md5": "4bad700d0bbfa2c632fdd38319e32690",
+                "relative_path": "tensorrt/10.9.0/tars/TensorRT-10.9.0.34.Linux.x86_64-gnu.cuda-11.8.tar.gz",
+                "sha256": "9d0b5d81e388c5103c46c2f766f407781c40e1d6c9bf2584a05be64b13da04b0",
+                "size": "4422834383"
+            },
             "cuda12": {
                 "md5": "ee49e3e6e00b21274907956216b6769f",
                 "relative_path": "tensorrt/10.9.0/tars/TensorRT-10.9.0.34.Linux.x86_64-gnu.cuda-12.8.tar.gz",
