From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.torch-bin: 2.13.0 -> 2.14.1
Date: Wed, 21 Oct 2026 23:07:38 +0000
Message-ID: <577098.patch.1b7c93268a41@nixpkgs.nixlore.dev>
In-Reply-To: <577098@nixpkgs.nixlore.dev>
References: <577098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577098/commits/1b7c93268a41231efa6d2624eed86f90a5cfa670
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/pytorch/compare/v2.13.0...v2.14.1

Changelogs:
- https://github.com/pytorch/pytorch/releases/tag/v2.14.0
- https://github.com/pytorch/pytorch/releases/tag/v2.14.1
---
 .../torch/bin/binary-hashes.nix               | 92 +++++++++----------
 .../python-modules/torch/bin/default.nix      |  2 +-
 2 files changed, 47 insertions(+), 47 deletions(-)

diff --git a/pkgs/development/python-modules/torch/bin/binary-hashes.nix b/pkgs/development/python-modules/torch/bin/binary-hashes.nix
index be0d654f46aa..cd1dfca217fb 100644
--- a/pkgs/development/python-modules/torch/bin/binary-hashes.nix
+++ b/pkgs/development/python-modules/torch/bin/binary-hashes.nix
@@ -7,81 +7,81 @@
 
 version:
 builtins.getAttr version {
-  "2.13.0" = {
+  "2.14.1" = {
     x86_64-linux-310 = {
-      name = "torch-2.13.0+cu130-cp310-cp310-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu130/torch-2.13.0%2Bcu130-cp310-cp310-manylinux_2_28_x86_64.whl";
-      hash = "sha256-g3ZymBCRSPEN4SQoezkrxY10+ZOOlDDyb5/Wae+4r5w=";
+      name = "torch-2.14.1+cu130-cp310-cp310-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu130/torch-2.14.1%2Bcu130-cp310-cp310-manylinux_2_28_x86_64.whl";
+      hash = "sha256-UkA5vuH9t+lvlDdoM1upZKitKn1eQVJdptxIl64n7RY=";
     };
     x86_64-linux-311 = {
-      name = "torch-2.13.0+cu130-cp311-cp311-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu130/torch-2.13.0%2Bcu130-cp311-cp311-manylinux_2_28_x86_64.whl";
-      hash = "sha256-eUZkwFo0cKXnOER7VElcxrvx78pIvyeUJwqJfZ9DVsQ=";
+      name = "torch-2.14.1+cu130-cp311-cp311-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu130/torch-2.14.1%2Bcu130-cp311-cp311-manylinux_2_28_x86_64.whl";
+      hash = "sha256-kCO2pThxTjcP6eAn/CDFxgC743WbedmhpvB+c8QNuNA=";
     };
     x86_64-linux-312 = {
-      name = "torch-2.13.0+cu130-cp312-cp312-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu130/torch-2.13.0%2Bcu130-cp312-cp312-manylinux_2_28_x86_64.whl";
-      hash = "sha256-jbczjmiVw9S9iaAv9CCVB9Hwzy/+s7iYU4taB9HqjB4=";
+      name = "torch-2.14.1+cu130-cp312-cp312-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu130/torch-2.14.1%2Bcu130-cp312-cp312-manylinux_2_28_x86_64.whl";
+      hash = "sha256-U1myVaxowMq7gpOVKzjgDw0aVwgVzYfxm2GvcCwHFBA=";
     };
     x86_64-linux-313 = {
-      name = "torch-2.13.0+cu130-cp313-cp313-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu130/torch-2.13.0%2Bcu130-cp313-cp313-manylinux_2_28_x86_64.whl";
-      hash = "sha256-lb260vB4a9RIky5LcqZASqIikNtuyVTiTt+m0zyDPI8=";
+      name = "torch-2.14.1+cu130-cp313-cp313-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu130/torch-2.14.1%2Bcu130-cp313-cp313-manylinux_2_28_x86_64.whl";
+      hash = "sha256-OnjqCk1mBcHjUbM6uKq+RN24FSOc7ADMb4VVXSbApaU=";
     };
     x86_64-linux-314 = {
-      name = "torch-2.13.0+cu130-cp314-cp314-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu130/torch-2.13.0%2Bcu130-cp314-cp314-manylinux_2_28_x86_64.whl";
-      hash = "sha256-4jEwKkVymNAjb3veMQglaPbNBhO2a060aEnorVPC440=";
+      name = "torch-2.14.1+cu130-cp314-cp314-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu130/torch-2.14.1%2Bcu130-cp314-cp314-manylinux_2_28_x86_64.whl";
+      hash = "sha256-Ugb6gxY6px3AGGY3sqouw/txFIkgOf3ePJG/VwvSO6g=";
     };
     aarch64-darwin-310 = {
-      name = "torch-2.13.0-cp310-none-macosx_14_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.13.0-cp310-cp310-macosx_14_0_arm64.whl";
-      hash = "sha256-lPDeEpkW93uNwseo7/ZEz+3f5Z45yfVen24XVDQQKB0=";
+      name = "torch-2.14.1-cp310-none-macosx_14_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.14.1-cp310-cp310-macosx_14_0_arm64.whl";
+      hash = "sha256-46wKhi8egaI70rn/l5wYmiFU5zHAbUxTC/vyZC/wHd8=";
     };
     aarch64-darwin-311 = {
-      name = "torch-2.13.0-cp311-none-macosx_14_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.13.0-cp311-cp311-macosx_14_0_arm64.whl";
-      hash = "sha256-52+bzsxSuP9xEjmi91R9U1PflYeKsjLwdzwdlZKLkvg=";
+      name = "torch-2.14.1-cp311-none-macosx_14_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.14.1-cp311-cp311-macosx_14_0_arm64.whl";
+      hash = "sha256-ewZwtUXxtzKjIZlm5nBLJzmKMqdkvHzOBl5AsULc+KE=";
     };
     aarch64-darwin-312 = {
-      name = "torch-2.13.0-cp312-none-macosx_14_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.13.0-cp312-cp312-macosx_14_0_arm64.whl";
-      hash = "sha256-L+Ioq6KQ0UufMbBJvlUNvUacP9MBPXoZcFswRU2pcCc=";
+      name = "torch-2.14.1-cp312-none-macosx_14_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.14.1-cp312-cp312-macosx_14_0_arm64.whl";
+      hash = "sha256-nPMILSVWDvse75IYcVlSJ8DPMFq7d2HKRba5iO9s3UU=";
     };
     aarch64-darwin-313 = {
-      name = "torch-2.13.0-cp313-none-macosx_14_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.13.0-cp313-cp313-macosx_14_0_arm64.whl";
-      hash = "sha256-M0SYmc5UlsG4S0hTF52U/RAgKK4UBzFNn7lWu3nnDQk=";
+      name = "torch-2.14.1-cp313-none-macosx_14_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.14.1-cp313-cp313-macosx_14_0_arm64.whl";
+      hash = "sha256-gnYsdScHnx4Xp3FoQ2LtUUAOO8cpQt8wIX5A8nxoFtc=";
     };
     aarch64-darwin-314 = {
-      name = "torch-2.13.0-cp314-cp314-macosx_14_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.13.0-cp314-cp314-macosx_14_0_arm64.whl";
-      hash = "sha256-2EmzkOB9jTM86OyvkbJzxlbFmDeaGcms8TGKiD9rORw=";
+      name = "torch-2.14.1-cp314-cp314-macosx_14_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.14.1-cp314-cp314-macosx_14_0_arm64.whl";
+      hash = "sha256-F7Mv1oq+lCnZNsZDV54kRl5xdKBsFou/zAE5WogbyK8=";
     };
     aarch64-linux-310 = {
-      name = "torch-2.13.0+cpu-cp310-cp310-manylinux_2_28_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.13.0%2Bcpu-cp310-cp310-manylinux_2_28_aarch64.whl";
-      hash = "sha256-8CjkKL3e6VzbhuJHAlTpXJr2KTYkiFUMIA7UeTElqBc=";
+      name = "torch-2.14.1+cpu-cp310-cp310-manylinux_2_28_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.14.1%2Bcpu-cp310-cp310-manylinux_2_28_aarch64.whl";
+      hash = "sha256-uGn+k1jJDdgtAtuJrviXKd+TqJpIt8PiGncZq/VVhrM=";
     };
     aarch64-linux-311 = {
-      name = "torch-2.13.0+cpu-cp311-cp311-manylinux_2_28_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.13.0%2Bcpu-cp311-cp311-manylinux_2_28_aarch64.whl";
-      hash = "sha256-hEU7aVCOx5kC+JnF7ZSVrLniu+n9pfHV1vGePDhC4ac=";
+      name = "torch-2.14.1+cpu-cp311-cp311-manylinux_2_28_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.14.1%2Bcpu-cp311-cp311-manylinux_2_28_aarch64.whl";
+      hash = "sha256-NqA6P4fsh1yjnI4p7MuvD8cEYF94o/fxefFXBIw8OV4=";
     };
     aarch64-linux-312 = {
-      name = "torch-2.13.0+cpu-cp312-cp312-manylinux_2_28_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.13.0%2Bcpu-cp312-cp312-manylinux_2_28_aarch64.whl";
-      hash = "sha256-bzB8LDLXZP/G/2iTuAH61tR1Lz5nlmy4q/GENCfAJgQ=";
+      name = "torch-2.14.1+cpu-cp312-cp312-manylinux_2_28_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.14.1%2Bcpu-cp312-cp312-manylinux_2_28_aarch64.whl";
+      hash = "sha256-KvZJmUs23/xicXXD8wbZ5ROjCbWNRhmscQdXdhMzZFQ=";
     };
     aarch64-linux-313 = {
-      name = "torch-2.13.0+cpu-cp313-cp313-manylinux_2_28_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.13.0%2Bcpu-cp313-cp313-manylinux_2_28_aarch64.whl";
-      hash = "sha256-C499BCMCeui5DHl3xifzN58yU2OggiTf+tm0staEqD0=";
+      name = "torch-2.14.1+cpu-cp313-cp313-manylinux_2_28_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.14.1%2Bcpu-cp313-cp313-manylinux_2_28_aarch64.whl";
+      hash = "sha256-eDo97BDScuQO0/GgXsIoQAMA0yKbj3UhqTJ2RfrohkY=";
     };
     aarch64-linux-314 = {
-      name = "torch-2.13.0+cpu-cp314-cp314-manylinux_2_28_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.13.0%2Bcpu-cp314-cp314-manylinux_2_28_aarch64.whl";
-      hash = "sha256-ygIfnrL4NFyD+gPjoEWHMIr7jfcb1HJnCz7OAN9YYhw=";
+      name = "torch-2.14.1+cpu-cp314-cp314-manylinux_2_28_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.14.1%2Bcpu-cp314-cp314-manylinux_2_28_aarch64.whl";
+      hash = "sha256-9WzSOjvwA7++09oGRboJs8zGbAovKscmqbmPNODkkm8=";
     };
   };
 }
diff --git a/pkgs/development/python-modules/torch/bin/default.nix b/pkgs/development/python-modules/torch/bin/default.nix
index abceb32b8eb7..6d5720c45b4e 100644
--- a/pkgs/development/python-modules/torch/bin/default.nix
+++ b/pkgs/development/python-modules/torch/bin/default.nix
@@ -38,7 +38,7 @@ let
   pyVerNoDot = builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion;
   srcs = import ./binary-hashes.nix version;
   unsupported = throw "Unsupported system";
-  version = "2.13.0";
+  version = "2.14.1";
   cuda-bindings' = cuda-bindings.override { inherit cudaPackages; };
 in
 buildPythonPackage {
