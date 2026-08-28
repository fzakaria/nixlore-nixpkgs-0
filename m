From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.torchvision-bin: 0.27.1 -> 0.28.0
Date: Fri, 28 Aug 2026 20:13:53 +0000
Message-ID: <557493.patch.c1c6d88a57af@nixpkgs.nixlore.dev>
In-Reply-To: <557493@nixpkgs.nixlore.dev>
References: <557493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557493/commits/c1c6d88a57af8ce523232b2da6a1ac7f14f1463a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchvision/bin.nix        |  7 +-
 .../torchvision/binary-hashes.nix             | 92 +++++++++----------
 2 files changed, 49 insertions(+), 50 deletions(-)

diff --git a/pkgs/development/python-modules/torchvision/bin.nix b/pkgs/development/python-modules/torchvision/bin.nix
index e01e9b3288b0..8cca3a8bb4ba 100644
--- a/pkgs/development/python-modules/torchvision/bin.nix
+++ b/pkgs/development/python-modules/torchvision/bin.nix
@@ -22,14 +22,13 @@ let
   pyVerNoDot = builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion;
   srcs = import ./binary-hashes.nix version;
   unsupported = throw "Unsupported system";
-  version = "0.27.1";
+  version = "0.28.0";
 in
 buildPythonPackage {
-  inherit version;
-
   pname = "torchvision";
-
+  inherit version;
   format = "wheel";
+  __structuredAttrs = true;
 
   src = fetchurl srcs."${stdenv.system}-${pyVerNoDot}" or unsupported;
 
diff --git a/pkgs/development/python-modules/torchvision/binary-hashes.nix b/pkgs/development/python-modules/torchvision/binary-hashes.nix
index d5ed92d44c9d..35249dfce2d8 100644
--- a/pkgs/development/python-modules/torchvision/binary-hashes.nix
+++ b/pkgs/development/python-modules/torchvision/binary-hashes.nix
@@ -7,81 +7,81 @@
 
 version:
 builtins.getAttr version {
-  "0.27.1" = {
+  "0.28.0" = {
     x86_64-linux-310 = {
-      name = "torchvision-0.27.1-cp310-cp310-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu130/torchvision-0.27.1%2Bcu130-cp310-cp310-manylinux_2_28_x86_64.whl";
-      hash = "sha256-RtNxOnPEU70t8DM0DAWkz0Rh1v25IUMm6GAJGDT9oMo=";
+      name = "torchvision-0.28.0-cp310-cp310-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu130/torchvision-0.28.0%2Bcu130-cp310-cp310-manylinux_2_28_x86_64.whl";
+      hash = "sha256-GcLRi7yMOxpmbw1B+R2PYk+RL6/61CE3EGHd3aUrqOo=";
     };
     x86_64-linux-311 = {
-      name = "torchvision-0.27.1-cp311-cp311-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu130/torchvision-0.27.1%2Bcu130-cp311-cp311-manylinux_2_28_x86_64.whl";
-      hash = "sha256-VRS3+oog7QcwEHsQi/Lpb8iIEOsIMJRua7U9aF4SnU4=";
+      name = "torchvision-0.28.0-cp311-cp311-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu130/torchvision-0.28.0%2Bcu130-cp311-cp311-manylinux_2_28_x86_64.whl";
+      hash = "sha256-Z4k89PtKznPaYJaGN7Hra72MsyJplfEjIuwAQfuumKE=";
     };
     x86_64-linux-312 = {
-      name = "torchvision-0.27.1-cp312-cp312-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu130/torchvision-0.27.1%2Bcu130-cp312-cp312-manylinux_2_28_x86_64.whl";
-      hash = "sha256-q7/HJFl8FtoXcAKhaXmqjETEiYyXvLcxtkfMV1B/V3I=";
+      name = "torchvision-0.28.0-cp312-cp312-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu130/torchvision-0.28.0%2Bcu130-cp312-cp312-manylinux_2_28_x86_64.whl";
+      hash = "sha256-igAI00zMToEGa5f/CuWjTGdr/fNGS69AwBsyDcmkXOA=";
     };
     x86_64-linux-313 = {
-      name = "torchvision-0.27.1-cp313-cp313-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu130/torchvision-0.27.1%2Bcu130-cp313-cp313-manylinux_2_28_x86_64.whl";
-      hash = "sha256-+fAI1LGy8BPq977Bqf8iEmNYHXdmjU4eDpw+01HVZGU=";
+      name = "torchvision-0.28.0-cp313-cp313-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu130/torchvision-0.28.0%2Bcu130-cp313-cp313-manylinux_2_28_x86_64.whl";
+      hash = "sha256-+jwfh/hmZ1YjgOPORn4AA3H6iK3vrsclErOdECGi9YE=";
     };
     x86_64-linux-314 = {
-      name = "torchvision-0.27.1-cp314-cp314-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu130/torchvision-0.27.1%2Bcu130-cp314-cp314-manylinux_2_28_x86_64.whl";
-      hash = "sha256-xS179F2vZqghkWYOf4VSB0bCca097xQXzngnlnT+Q6A=";
+      name = "torchvision-0.28.0-cp314-cp314-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu130/torchvision-0.28.0%2Bcu130-cp314-cp314-manylinux_2_28_x86_64.whl";
+      hash = "sha256-RV66sGSBmOBryBc5VprZtOpsj6bNncVFmBUsbOYoXc0=";
     };
     aarch64-darwin-310 = {
-      name = "torchvision-0.27.1-cp310-cp310-macosx_14_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.27.1-cp310-cp310-macosx_14_0_arm64.whl";
-      hash = "sha256-aLpjtIr5LwbbmVrbI9hBGZPbod7nBaTpJBG4OgCTC38=";
+      name = "torchvision-0.28.0-cp310-cp310-macosx_14_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torchvision-0.28.0-cp310-cp310-macosx_14_0_arm64.whl";
+      hash = "sha256-Kh70tvS/WCi0jPrZc3LImC25BoMIhLKGi6XD35N6fYE=";
     };
     aarch64-darwin-311 = {
-      name = "torchvision-0.27.1-cp311-cp311-macosx_14_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.27.1-cp311-cp311-macosx_14_0_arm64.whl";
-      hash = "sha256-rYdDqcEsjBJK0KFJHlTDygx0npHjdOPZITYGCyLJ4PQ=";
+      name = "torchvision-0.28.0-cp311-cp311-macosx_14_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torchvision-0.28.0-cp311-cp311-macosx_14_0_arm64.whl";
+      hash = "sha256-g/5sAghmqFrNfZfezMRf8R1m2vQpFtBDlqQwnGbAzLg=";
     };
     aarch64-darwin-312 = {
-      name = "torchvision-0.27.1-cp312-cp312-macosx_14_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.27.1-cp312-cp312-macosx_14_0_arm64.whl";
-      hash = "sha256-RIq/w7q6mE2kV39zcgnkRdpr6T47X0eZ2QFiv2Hj9IU=";
+      name = "torchvision-0.28.0-cp312-cp312-macosx_14_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torchvision-0.28.0-cp312-cp312-macosx_14_0_arm64.whl";
+      hash = "sha256-6fVMMM1S4+9/0DTMabe7fglk4cj4dD4BirkulbQPnu4=";
     };
     aarch64-darwin-313 = {
-      name = "torchvision-0.27.1-cp313-cp313-macosx_14_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.27.1-cp313-cp313-macosx_14_0_arm64.whl";
-      hash = "sha256-1gMRptCN+QX5ZWo6MS8Kj1Xw1GMhvHN7rTCo3slkQwk=";
+      name = "torchvision-0.28.0-cp313-cp313-macosx_14_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torchvision-0.28.0-cp313-cp313-macosx_14_0_arm64.whl";
+      hash = "sha256-1IO0qj9SN1aQU/dJzRorW7VIykVuQEYaXdCH8hFJ0SM=";
     };
     aarch64-darwin-314 = {
-      name = "torchvision-0.27.1-cp314-cp314-macosx_14_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.27.1-cp314-cp314-macosx_14_0_arm64.whl";
-      hash = "sha256-n171mtYOaVeW7Ka2TpfLmyG51UY8rFrA74bPtytuXbk=";
+      name = "torchvision-0.28.0-cp314-cp314-macosx_14_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torchvision-0.28.0-cp314-cp314-macosx_14_0_arm64.whl";
+      hash = "sha256-O9nbpVIkqdtKLXf2/qpWUXcNjI6G09DdsPpr7FTIcSs=";
     };
     aarch64-linux-310 = {
-      name = "torchvision-0.27.1-cp310-cp310-linux_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.27.1%2Bcpu-cp310-cp310-manylinux_2_28_aarch64.whl";
-      hash = "sha256-MyPtuQDKRtKduiZ+6AnlX+X+Cc09n1QSSnxe0zpqLb4=";
+      name = "torchvision-0.28.0-cp310-cp310-linux_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torchvision-0.28.0%2Bcpu-cp310-cp310-manylinux_2_28_aarch64.whl";
+      hash = "sha256-fYHaKATaUsl4jy1ajQqt3Oqfzm6118bhmjK0C07Qt1o=";
     };
     aarch64-linux-311 = {
-      name = "torchvision-0.27.1-cp311-cp311-linux_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.27.1%2Bcpu-cp311-cp311-manylinux_2_28_aarch64.whl";
-      hash = "sha256-P6NBdGcak08Wb5UnrLd4ctjKFs1ewh76o4VkYDPgUG4=";
+      name = "torchvision-0.28.0-cp311-cp311-linux_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torchvision-0.28.0%2Bcpu-cp311-cp311-manylinux_2_28_aarch64.whl";
+      hash = "sha256-IpWBk9ckRO18vMZlukghox5SefnE0a0IUgkYswiWt4o=";
     };
     aarch64-linux-312 = {
-      name = "torchvision-0.27.1-cp312-cp312-linux_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.27.1%2Bcpu-cp312-cp312-manylinux_2_28_aarch64.whl";
-      hash = "sha256-Y3g4M4sGCC8h/T9A1Lxw+H+MtcQXUwx06J2COVKAS8c=";
+      name = "torchvision-0.28.0-cp312-cp312-linux_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torchvision-0.28.0%2Bcpu-cp312-cp312-manylinux_2_28_aarch64.whl";
+      hash = "sha256-L3aMT21a321VNQYf1p7ESCdgi6wOluEhFJQqb9/OEQc=";
     };
     aarch64-linux-313 = {
-      name = "torchvision-0.27.1-cp313-cp313-linux_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.27.1%2Bcpu-cp313-cp313-manylinux_2_28_aarch64.whl";
-      hash = "sha256-fV0JoOmEQREdAm6pJMIC43UtYkJbhLB2jZjAuwdHR/8=";
+      name = "torchvision-0.28.0-cp313-cp313-linux_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torchvision-0.28.0%2Bcpu-cp313-cp313-manylinux_2_28_aarch64.whl";
+      hash = "sha256-h5rm1OLjZRWC+3GH6v1TVgHLXQGVldR+LIdCYqAA6I4=";
     };
     aarch64-linux-314 = {
-      name = "torchvision-0.27.1-cp314-cp314-linux_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.27.1%2Bcpu-cp314-cp314-manylinux_2_28_aarch64.whl";
-      hash = "sha256-KQ67FCiA38qh/uw7RI3NPHBMLwORIyoe7Z7/XqXGWzU=";
+      name = "torchvision-0.28.0-cp314-cp314-linux_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torchvision-0.28.0%2Bcpu-cp314-cp314-manylinux_2_28_aarch64.whl";
+      hash = "sha256-Ohp2yN7LHXu+3TWIvMyQ+yaZRLcyGnc9sYFzW0IRVCI=";
     };
   };
 }
