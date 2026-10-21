From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.torchvision-bin: 0.28.0 -> 0.29.1
Date: Wed, 21 Oct 2026 23:07:39 +0000
Message-ID: <577098.patch.1667856737d2@nixpkgs.nixlore.dev>
In-Reply-To: <577098@nixpkgs.nixlore.dev>
References: <577098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577098/commits/1667856737d231eef20b7b47dd8fb50d3201ba5f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/vision/compare/v0.28.0...v0.29.1

Changelog: https://github.com/pytorch/vision/releases/tag/v0.29.1
---
 .../python-modules/torchvision/bin.nix        |  2 +-
 .../torchvision/binary-hashes.nix             | 92 +++++++++----------
 2 files changed, 47 insertions(+), 47 deletions(-)

diff --git a/pkgs/development/python-modules/torchvision/bin.nix b/pkgs/development/python-modules/torchvision/bin.nix
index 8cca3a8bb4ba..5668e09df040 100644
--- a/pkgs/development/python-modules/torchvision/bin.nix
+++ b/pkgs/development/python-modules/torchvision/bin.nix
@@ -22,7 +22,7 @@ let
   pyVerNoDot = builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion;
   srcs = import ./binary-hashes.nix version;
   unsupported = throw "Unsupported system";
-  version = "0.28.0";
+  version = "0.29.1";
 in
 buildPythonPackage {
   pname = "torchvision";
diff --git a/pkgs/development/python-modules/torchvision/binary-hashes.nix b/pkgs/development/python-modules/torchvision/binary-hashes.nix
index 35249dfce2d8..972228f14780 100644
--- a/pkgs/development/python-modules/torchvision/binary-hashes.nix
+++ b/pkgs/development/python-modules/torchvision/binary-hashes.nix
@@ -7,81 +7,81 @@
 
 version:
 builtins.getAttr version {
-  "0.28.0" = {
+  "0.29.1" = {
     x86_64-linux-310 = {
-      name = "torchvision-0.28.0-cp310-cp310-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu130/torchvision-0.28.0%2Bcu130-cp310-cp310-manylinux_2_28_x86_64.whl";
-      hash = "sha256-GcLRi7yMOxpmbw1B+R2PYk+RL6/61CE3EGHd3aUrqOo=";
+      name = "torchvision-0.29.1-cp310-cp310-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu130/torchvision-0.29.1%2Bcu130-cp310-cp310-manylinux_2_28_x86_64.whl";
+      hash = "sha256-MP/hPCBfGzVU3AxSfLy9N+9uCe7kpFtboLvjM2792gE=";
     };
     x86_64-linux-311 = {
-      name = "torchvision-0.28.0-cp311-cp311-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu130/torchvision-0.28.0%2Bcu130-cp311-cp311-manylinux_2_28_x86_64.whl";
-      hash = "sha256-Z4k89PtKznPaYJaGN7Hra72MsyJplfEjIuwAQfuumKE=";
+      name = "torchvision-0.29.1-cp311-cp311-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu130/torchvision-0.29.1%2Bcu130-cp311-cp311-manylinux_2_28_x86_64.whl";
+      hash = "sha256-tNeSF/jqZ1ikWOPu1marryVuJ3u84d6r3Uyn5pz3SfY=";
     };
     x86_64-linux-312 = {
-      name = "torchvision-0.28.0-cp312-cp312-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu130/torchvision-0.28.0%2Bcu130-cp312-cp312-manylinux_2_28_x86_64.whl";
-      hash = "sha256-igAI00zMToEGa5f/CuWjTGdr/fNGS69AwBsyDcmkXOA=";
+      name = "torchvision-0.29.1-cp312-cp312-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu130/torchvision-0.29.1%2Bcu130-cp312-cp312-manylinux_2_28_x86_64.whl";
+      hash = "sha256-zmtR1f+tQesdIv9hyzBEFalcG/pDHcAKgMjs4Ggiw7c=";
     };
     x86_64-linux-313 = {
-      name = "torchvision-0.28.0-cp313-cp313-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu130/torchvision-0.28.0%2Bcu130-cp313-cp313-manylinux_2_28_x86_64.whl";
-      hash = "sha256-+jwfh/hmZ1YjgOPORn4AA3H6iK3vrsclErOdECGi9YE=";
+      name = "torchvision-0.29.1-cp313-cp313-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu130/torchvision-0.29.1%2Bcu130-cp313-cp313-manylinux_2_28_x86_64.whl";
+      hash = "sha256-R/AArLJEmygdQ3B8kBFqMMf6ACx/e79pdrzCVi3VeHs=";
     };
     x86_64-linux-314 = {
-      name = "torchvision-0.28.0-cp314-cp314-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu130/torchvision-0.28.0%2Bcu130-cp314-cp314-manylinux_2_28_x86_64.whl";
-      hash = "sha256-RV66sGSBmOBryBc5VprZtOpsj6bNncVFmBUsbOYoXc0=";
+      name = "torchvision-0.29.1-cp314-cp314-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu130/torchvision-0.29.1%2Bcu130-cp314-cp314-manylinux_2_28_x86_64.whl";
+      hash = "sha256-pb2tZnAFwU5ELd95M8BI4CGDSvr0jmS5IMrra9HNfRU=";
     };
     aarch64-darwin-310 = {
-      name = "torchvision-0.28.0-cp310-cp310-macosx_14_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.28.0-cp310-cp310-macosx_14_0_arm64.whl";
-      hash = "sha256-Kh70tvS/WCi0jPrZc3LImC25BoMIhLKGi6XD35N6fYE=";
+      name = "torchvision-0.29.1-cp310-cp310-macosx_14_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torchvision-0.29.1-cp310-cp310-macosx_14_0_arm64.whl";
+      hash = "sha256-nvjem0pHsA2+Cmo1u6IpB/hvCRre9Xp28VgVAtv8Wfg=";
     };
     aarch64-darwin-311 = {
-      name = "torchvision-0.28.0-cp311-cp311-macosx_14_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.28.0-cp311-cp311-macosx_14_0_arm64.whl";
-      hash = "sha256-g/5sAghmqFrNfZfezMRf8R1m2vQpFtBDlqQwnGbAzLg=";
+      name = "torchvision-0.29.1-cp311-cp311-macosx_14_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torchvision-0.29.1-cp311-cp311-macosx_14_0_arm64.whl";
+      hash = "sha256-iAwceJ/ZzcMc202+kGuMdL2Lm3BQnMn//muZatCg9lY=";
     };
     aarch64-darwin-312 = {
-      name = "torchvision-0.28.0-cp312-cp312-macosx_14_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.28.0-cp312-cp312-macosx_14_0_arm64.whl";
-      hash = "sha256-6fVMMM1S4+9/0DTMabe7fglk4cj4dD4BirkulbQPnu4=";
+      name = "torchvision-0.29.1-cp312-cp312-macosx_14_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torchvision-0.29.1-cp312-cp312-macosx_14_0_arm64.whl";
+      hash = "sha256-O2650vj+m5PZ03Y3dJ3zYe/u0TPZbd1QMYShtbErsn8=";
     };
     aarch64-darwin-313 = {
-      name = "torchvision-0.28.0-cp313-cp313-macosx_14_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.28.0-cp313-cp313-macosx_14_0_arm64.whl";
-      hash = "sha256-1IO0qj9SN1aQU/dJzRorW7VIykVuQEYaXdCH8hFJ0SM=";
+      name = "torchvision-0.29.1-cp313-cp313-macosx_14_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torchvision-0.29.1-cp313-cp313-macosx_14_0_arm64.whl";
+      hash = "sha256-sLPedvLuVni3lQuplxz3LZxYh815k9theIVS83Fob+0=";
     };
     aarch64-darwin-314 = {
-      name = "torchvision-0.28.0-cp314-cp314-macosx_14_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.28.0-cp314-cp314-macosx_14_0_arm64.whl";
-      hash = "sha256-O9nbpVIkqdtKLXf2/qpWUXcNjI6G09DdsPpr7FTIcSs=";
+      name = "torchvision-0.29.1-cp314-cp314-macosx_14_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torchvision-0.29.1-cp314-cp314-macosx_14_0_arm64.whl";
+      hash = "sha256-wzy9WWr6E8JN51Lq1DfrXaSChe/W3CoGVDlIghv95Xo=";
     };
     aarch64-linux-310 = {
-      name = "torchvision-0.28.0-cp310-cp310-linux_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.28.0%2Bcpu-cp310-cp310-manylinux_2_28_aarch64.whl";
-      hash = "sha256-fYHaKATaUsl4jy1ajQqt3Oqfzm6118bhmjK0C07Qt1o=";
+      name = "torchvision-0.29.1-cp310-cp310-linux_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torchvision-0.29.1%2Bcpu-cp310-cp310-manylinux_2_28_aarch64.whl";
+      hash = "sha256-DKn8x8NcoAaC4zonj7xZYjNVLlZBfiVIhhvN0CNmC1E=";
     };
     aarch64-linux-311 = {
-      name = "torchvision-0.28.0-cp311-cp311-linux_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.28.0%2Bcpu-cp311-cp311-manylinux_2_28_aarch64.whl";
-      hash = "sha256-IpWBk9ckRO18vMZlukghox5SefnE0a0IUgkYswiWt4o=";
+      name = "torchvision-0.29.1-cp311-cp311-linux_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torchvision-0.29.1%2Bcpu-cp311-cp311-manylinux_2_28_aarch64.whl";
+      hash = "sha256-4QAleqLNiEAIjTIcM48CZX+vQ9gC1HDdjct/9AA1U9I=";
     };
     aarch64-linux-312 = {
-      name = "torchvision-0.28.0-cp312-cp312-linux_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.28.0%2Bcpu-cp312-cp312-manylinux_2_28_aarch64.whl";
-      hash = "sha256-L3aMT21a321VNQYf1p7ESCdgi6wOluEhFJQqb9/OEQc=";
+      name = "torchvision-0.29.1-cp312-cp312-linux_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torchvision-0.29.1%2Bcpu-cp312-cp312-manylinux_2_28_aarch64.whl";
+      hash = "sha256-MFj4VeZQiTMOyYe4ysHM9eeibNR1+MqyBZe1V33ch2c=";
     };
     aarch64-linux-313 = {
-      name = "torchvision-0.28.0-cp313-cp313-linux_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.28.0%2Bcpu-cp313-cp313-manylinux_2_28_aarch64.whl";
-      hash = "sha256-h5rm1OLjZRWC+3GH6v1TVgHLXQGVldR+LIdCYqAA6I4=";
+      name = "torchvision-0.29.1-cp313-cp313-linux_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torchvision-0.29.1%2Bcpu-cp313-cp313-manylinux_2_28_aarch64.whl";
+      hash = "sha256-8e91JBGgMddPeEiMLsk2GfDXWmx2JAm3pUGVkFRXjyw=";
     };
     aarch64-linux-314 = {
-      name = "torchvision-0.28.0-cp314-cp314-linux_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.28.0%2Bcpu-cp314-cp314-manylinux_2_28_aarch64.whl";
-      hash = "sha256-Ohp2yN7LHXu+3TWIvMyQ+yaZRLcyGnc9sYFzW0IRVCI=";
+      name = "torchvision-0.29.1-cp314-cp314-linux_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torchvision-0.29.1%2Bcpu-cp314-cp314-manylinux_2_28_aarch64.whl";
+      hash = "sha256-GSpG0cy4EYgQzvDDhS2Q9LpRYL/LCcZ0Bi03U7m5dxk=";
     };
   };
 }
