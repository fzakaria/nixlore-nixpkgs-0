From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.triton-bin: 3.8.0 -> 3.9.0
Date: Fri, 06 Nov 2026 23:16:35 +0000
Message-ID: <584198.patch.161a0875108a@nixpkgs.nixlore.dev>
In-Reply-To: <584198@nixpkgs.nixlore.dev>
References: <584198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584198/commits/161a0875108a7a41e047078d53ec125b475ac317
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/triton-lang/triton/compare/v3.8.0...v3.9.0

Changelog: https://github.com/triton-lang/triton/releases/tag/v3.9.0

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../development/python-modules/triton/bin.nix |  2 +-
 .../python-modules/triton/binary-hashes.nix   | 60 ++++++++-----------
 .../python-modules/triton/prefetch.sh         | 16 +++--
 3 files changed, 33 insertions(+), 45 deletions(-)

diff --git a/pkgs/development/python-modules/triton/bin.nix b/pkgs/development/python-modules/triton/bin.nix
index f2d02abbf443..3d1223909229 100644
--- a/pkgs/development/python-modules/triton/bin.nix
+++ b/pkgs/development/python-modules/triton/bin.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "triton";
-  version = "3.8.0";
+  version = "3.9.0";
   format = "wheel";
   __structuredAttrs = true;
 
diff --git a/pkgs/development/python-modules/triton/binary-hashes.nix b/pkgs/development/python-modules/triton/binary-hashes.nix
index abff47986b8b..3e01d0346275 100644
--- a/pkgs/development/python-modules/triton/binary-hashes.nix
+++ b/pkgs/development/python-modules/triton/binary-hashes.nix
@@ -7,56 +7,46 @@
 
 version:
 builtins.getAttr version {
-  "3.8.0" = {
-    x86_64-linux-310 = {
-      name = "triton-3.8.0-cp310-cp310-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
-      url = "https://download.pytorch.org/whl/triton-3.8.0-cp310-cp310-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
-      hash = "sha256-VEby/cXDzsEFR84Sz/rVCZHMOcW94uz4k2THxIrxsao=";
-    };
+  "3.9.0" = {
     x86_64-linux-311 = {
-      name = "triton-3.8.0-cp311-cp311-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
-      url = "https://download.pytorch.org/whl/triton-3.8.0-cp311-cp311-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
-      hash = "sha256-2INSEjsrBbRu/3RGThJCDEXg1txevSeQRsmUyI8Bq8o=";
+      name = "triton-3.9.0-cp311-cp311-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
+      url = "https://download.pytorch.org/whl/triton-3.9.0-cp311-cp311-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
+      hash = "sha256-FiIRigOLDG4W+koDBdpiyLPBWQTuHMTU5lhGollp5B4=";
     };
     x86_64-linux-312 = {
-      name = "triton-3.8.0-cp312-cp312-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
-      url = "https://download.pytorch.org/whl/triton-3.8.0-cp312-cp312-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
-      hash = "sha256-B6iLE+T36LF2kJQjirdRCaXbKoFgok3cScJNLvpEy1g=";
+      name = "triton-3.9.0-cp312-abi3-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
+      url = "https://download.pytorch.org/whl/triton-3.9.0-cp312-abi3-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
+      hash = "sha256-XlKrTi8dZPCsSUyapyNpe3k/gakcTK5MNmCMoLxCZ78=";
     };
     x86_64-linux-313 = {
-      name = "triton-3.8.0-cp313-cp313-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
-      url = "https://download.pytorch.org/whl/triton-3.8.0-cp313-cp313-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
-      hash = "sha256-Rgj/oRgkYeszzR1lXPEiIl+xTU0FWn51Sad5ptDpSwQ=";
+      name = "triton-3.9.0-cp312-abi3-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
+      url = "https://download.pytorch.org/whl/triton-3.9.0-cp312-abi3-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
+      hash = "sha256-XlKrTi8dZPCsSUyapyNpe3k/gakcTK5MNmCMoLxCZ78=";
     };
     x86_64-linux-314 = {
-      name = "triton-3.8.0-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
-      url = "https://download.pytorch.org/whl/triton-3.8.0-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
-      hash = "sha256-SJ7+VmQeG8XT3zyfO6m8x7uN7kBpGuiMz1STiHN5UaI=";
-    };
-    aarch64-linux-310 = {
-      name = "triton-3.8.0-cp310-cp310-linux_aarch64.whl";
-      url = "https://download.pytorch.org/whl/triton-3.8.0-cp310-cp310-linux_aarch64.whl";
-      hash = "sha256-bWAD+dhvY9ukYhyBuDubxM8K64qERb7jBRYNrN10huk=";
+      name = "triton-3.9.0-cp312-abi3-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
+      url = "https://download.pytorch.org/whl/triton-3.9.0-cp312-abi3-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
+      hash = "sha256-XlKrTi8dZPCsSUyapyNpe3k/gakcTK5MNmCMoLxCZ78=";
     };
     aarch64-linux-311 = {
-      name = "triton-3.8.0-cp311-cp311-linux_aarch64.whl";
-      url = "https://download.pytorch.org/whl/triton-3.8.0-cp311-cp311-linux_aarch64.whl";
-      hash = "sha256-GXsFdsvPNU8noqva5jjHLAPZPyV0hEBSiHsMmP2Pjhw=";
+      name = "triton-3.9.0-cp311-cp311-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl";
+      url = "https://download.pytorch.org/whl/triton-3.9.0-cp311-cp311-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl";
+      hash = "sha256-/qrsE1eMqEMB1WHQNMsIs64pPX8Lera43bstZ5Y2NxY=";
     };
     aarch64-linux-312 = {
-      name = "triton-3.8.0-cp312-cp312-linux_aarch64.whl";
-      url = "https://download.pytorch.org/whl/triton-3.8.0-cp312-cp312-linux_aarch64.whl";
-      hash = "sha256-vDTLC/ScB0zowSRwFp8MQ0muxYipGo9nfZXM2ReXb3E=";
+      name = "triton-3.9.0-cp312-abi3-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl";
+      url = "https://download.pytorch.org/whl/triton-3.9.0-cp312-abi3-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl";
+      hash = "sha256-VUL0MoRy/YJ9ux7EOHM2TCiUaCzD9dHHSmQ3YpAOJD4=";
     };
     aarch64-linux-313 = {
-      name = "triton-3.8.0-cp313-cp313-linux_aarch64.whl";
-      url = "https://download.pytorch.org/whl/triton-3.8.0-cp313-cp313-linux_aarch64.whl";
-      hash = "sha256-wYhLpekPxBCP2BkSOby4MF3nUyUf7jpY2mOBuHTyNMs=";
+      name = "triton-3.9.0-cp312-abi3-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl";
+      url = "https://download.pytorch.org/whl/triton-3.9.0-cp312-abi3-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl";
+      hash = "sha256-VUL0MoRy/YJ9ux7EOHM2TCiUaCzD9dHHSmQ3YpAOJD4=";
     };
     aarch64-linux-314 = {
-      name = "triton-3.8.0-cp314-cp314-linux_aarch64.whl";
-      url = "https://download.pytorch.org/whl/triton-3.8.0-cp314-cp314-linux_aarch64.whl";
-      hash = "sha256-9NoIqNpk/evM/u16gz5HPPt8Zw9YWi/h+vjUm+qz4b0=";
+      name = "triton-3.9.0-cp312-abi3-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl";
+      url = "https://download.pytorch.org/whl/triton-3.9.0-cp312-abi3-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl";
+      hash = "sha256-VUL0MoRy/YJ9ux7EOHM2TCiUaCzD9dHHSmQ3YpAOJD4=";
     };
   };
 }
diff --git a/pkgs/development/python-modules/triton/prefetch.sh b/pkgs/development/python-modules/triton/prefetch.sh
index 8d202c373ca9..8a5f4d429541 100755
--- a/pkgs/development/python-modules/triton/prefetch.sh
+++ b/pkgs/development/python-modules/triton/prefetch.sh
@@ -8,16 +8,14 @@ version=$1
 bucket="https://download.pytorch.org/whl"
 
 url_and_key_list=(
-  "x86_64-linux-310 $bucket/triton-${version}-cp310-cp310-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl triton-${version}-cp310-cp310-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl"
   "x86_64-linux-311 $bucket/triton-${version}-cp311-cp311-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl triton-${version}-cp311-cp311-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl"
-  "x86_64-linux-312 $bucket/triton-${version}-cp312-cp312-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl triton-${version}-cp312-cp312-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl"
-  "x86_64-linux-313 $bucket/triton-${version}-cp313-cp313-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl triton-${version}-cp313-cp313-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl"
-  "x86_64-linux-314 $bucket/triton-${version}-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl triton-${version}-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl"
-  "aarch64-linux-310 $bucket/triton-${version}-cp310-cp310-linux_aarch64.whl triton-${version}-cp310-cp310-linux_aarch64.whl"
-  "aarch64-linux-311 $bucket/triton-${version}-cp311-cp311-linux_aarch64.whl triton-${version}-cp311-cp311-linux_aarch64.whl"
-  "aarch64-linux-312 $bucket/triton-${version}-cp312-cp312-linux_aarch64.whl triton-${version}-cp312-cp312-linux_aarch64.whl"
-  "aarch64-linux-313 $bucket/triton-${version}-cp313-cp313-linux_aarch64.whl triton-${version}-cp313-cp313-linux_aarch64.whl"
-  "aarch64-linux-314 $bucket/triton-${version}-cp314-cp314-linux_aarch64.whl triton-${version}-cp314-cp314-linux_aarch64.whl"
+  "x86_64-linux-312 $bucket/triton-${version}-cp312-abi3-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl triton-${version}-cp312-abi3-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl"
+  "x86_64-linux-313 $bucket/triton-${version}-cp312-abi3-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl triton-${version}-cp312-abi3-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl"
+  "x86_64-linux-314 $bucket/triton-${version}-cp312-abi3-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl triton-${version}-cp312-abi3-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl"
+  "aarch64-linux-311 $bucket/triton-${version}-cp311-cp311-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl triton-${version}-cp311-cp311-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl"
+  "aarch64-linux-312 $bucket/triton-${version}-cp312-abi3-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl triton-${version}-cp312-abi3-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl"
+  "aarch64-linux-313 $bucket/triton-${version}-cp312-abi3-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl triton-${version}-cp312-abi3-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl"
+  "aarch64-linux-314 $bucket/triton-${version}-cp312-abi3-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl triton-${version}-cp312-abi3-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl"
 )
 
 hashfile="binary-hashes-$version.nix"
