From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.triton-bin: 3.7.1 -> 3.8.0
Date: Wed, 21 Oct 2026 23:07:37 +0000
Message-ID: <577098.patch.286e2bcc2bdc@nixpkgs.nixlore.dev>
In-Reply-To: <577098@nixpkgs.nixlore.dev>
References: <577098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577098/commits/286e2bcc2bdc51ed75d14c9243a08e53af649a18
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/triton-lang/triton/compare/v3.7.1...v3.8.0

Changelog: https://github.com/triton-lang/triton/releases/tag/v3.8.0
---
 .../development/python-modules/triton/bin.nix |  2 +-
 .../python-modules/triton/binary-hashes.nix   | 62 +++++++++----------
 2 files changed, 32 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/python-modules/triton/bin.nix b/pkgs/development/python-modules/triton/bin.nix
index d8d36a7f1a59..cae213d5be59 100644
--- a/pkgs/development/python-modules/triton/bin.nix
+++ b/pkgs/development/python-modules/triton/bin.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "triton";
-  version = "3.7.1";
+  version = "3.8.0";
   format = "wheel";
   __structuredAttrs = true;
 
diff --git a/pkgs/development/python-modules/triton/binary-hashes.nix b/pkgs/development/python-modules/triton/binary-hashes.nix
index e500e5e1c700..abff47986b8b 100644
--- a/pkgs/development/python-modules/triton/binary-hashes.nix
+++ b/pkgs/development/python-modules/triton/binary-hashes.nix
@@ -7,56 +7,56 @@
 
 version:
 builtins.getAttr version {
-  "3.7.1" = {
+  "3.8.0" = {
     x86_64-linux-310 = {
-      name = "triton-3.7.1-cp310-cp310-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
-      url = "https://download.pytorch.org/whl/triton-3.7.1-cp310-cp310-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
-      hash = "sha256-PWKx3zWPSfzCKdW3fno0bWapPpPBn2hyk26tupqsXwE=";
+      name = "triton-3.8.0-cp310-cp310-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
+      url = "https://download.pytorch.org/whl/triton-3.8.0-cp310-cp310-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
+      hash = "sha256-VEby/cXDzsEFR84Sz/rVCZHMOcW94uz4k2THxIrxsao=";
     };
     x86_64-linux-311 = {
-      name = "triton-3.7.1-cp311-cp311-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
-      url = "https://download.pytorch.org/whl/triton-3.7.1-cp311-cp311-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
-      hash = "sha256-QQ03hrLc8e95IEZnB4fcdCuo+ADPLG3d9W4GVvImDbY=";
+      name = "triton-3.8.0-cp311-cp311-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
+      url = "https://download.pytorch.org/whl/triton-3.8.0-cp311-cp311-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
+      hash = "sha256-2INSEjsrBbRu/3RGThJCDEXg1txevSeQRsmUyI8Bq8o=";
     };
     x86_64-linux-312 = {
-      name = "triton-3.7.1-cp312-cp312-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
-      url = "https://download.pytorch.org/whl/triton-3.7.1-cp312-cp312-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
-      hash = "sha256-IlkQ55FJgH3nSgymMWCqKFlWqNZKKVHVWJl8V+JYSuE=";
+      name = "triton-3.8.0-cp312-cp312-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
+      url = "https://download.pytorch.org/whl/triton-3.8.0-cp312-cp312-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
+      hash = "sha256-B6iLE+T36LF2kJQjirdRCaXbKoFgok3cScJNLvpEy1g=";
     };
     x86_64-linux-313 = {
-      name = "triton-3.7.1-cp313-cp313-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
-      url = "https://download.pytorch.org/whl/triton-3.7.1-cp313-cp313-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
-      hash = "sha256-WWiLm5JPiHMW3ND66ejL5pfuHR9qs4ZyOYLMns3r7gE=";
+      name = "triton-3.8.0-cp313-cp313-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
+      url = "https://download.pytorch.org/whl/triton-3.8.0-cp313-cp313-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
+      hash = "sha256-Rgj/oRgkYeszzR1lXPEiIl+xTU0FWn51Sad5ptDpSwQ=";
     };
     x86_64-linux-314 = {
-      name = "triton-3.7.1-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
-      url = "https://download.pytorch.org/whl/triton-3.7.1-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
-      hash = "sha256-xWy4EDSdNpkCC1t2lUKbm5l1dNqxufRrK2P6I9eVSJQ=";
+      name = "triton-3.8.0-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
+      url = "https://download.pytorch.org/whl/triton-3.8.0-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
+      hash = "sha256-SJ7+VmQeG8XT3zyfO6m8x7uN7kBpGuiMz1STiHN5UaI=";
     };
     aarch64-linux-310 = {
-      name = "triton-3.7.1-cp310-cp310-linux_aarch64.whl";
-      url = "https://download.pytorch.org/whl/triton-3.7.1-cp310-cp310-linux_aarch64.whl";
-      hash = "sha256-fwLYlMF26bgDI8RnkEnLEiGYkAJ1UBlFUFSKBMcLXC4=";
+      name = "triton-3.8.0-cp310-cp310-linux_aarch64.whl";
+      url = "https://download.pytorch.org/whl/triton-3.8.0-cp310-cp310-linux_aarch64.whl";
+      hash = "sha256-bWAD+dhvY9ukYhyBuDubxM8K64qERb7jBRYNrN10huk=";
     };
     aarch64-linux-311 = {
-      name = "triton-3.7.1-cp311-cp311-linux_aarch64.whl";
-      url = "https://download.pytorch.org/whl/triton-3.7.1-cp311-cp311-linux_aarch64.whl";
-      hash = "sha256-4EtCUt28vG1PUYuz6z1Yay531A7TKAHZp1EW2NbBFps=";
+      name = "triton-3.8.0-cp311-cp311-linux_aarch64.whl";
+      url = "https://download.pytorch.org/whl/triton-3.8.0-cp311-cp311-linux_aarch64.whl";
+      hash = "sha256-GXsFdsvPNU8noqva5jjHLAPZPyV0hEBSiHsMmP2Pjhw=";
     };
     aarch64-linux-312 = {
-      name = "triton-3.7.1-cp312-cp312-linux_aarch64.whl";
-      url = "https://download.pytorch.org/whl/triton-3.7.1-cp312-cp312-linux_aarch64.whl";
-      hash = "sha256-HwRqjSYV44mxuOik0QCgPzyx30vBoQemtnixhkQ7ssk=";
+      name = "triton-3.8.0-cp312-cp312-linux_aarch64.whl";
+      url = "https://download.pytorch.org/whl/triton-3.8.0-cp312-cp312-linux_aarch64.whl";
+      hash = "sha256-vDTLC/ScB0zowSRwFp8MQ0muxYipGo9nfZXM2ReXb3E=";
     };
     aarch64-linux-313 = {
-      name = "triton-3.7.1-cp313-cp313-linux_aarch64.whl";
-      url = "https://download.pytorch.org/whl/triton-3.7.1-cp313-cp313-linux_aarch64.whl";
-      hash = "sha256-NIlNUa/xq/ewF/vQxen+chEwXDWZFX/KJR4/QryPAM8=";
+      name = "triton-3.8.0-cp313-cp313-linux_aarch64.whl";
+      url = "https://download.pytorch.org/whl/triton-3.8.0-cp313-cp313-linux_aarch64.whl";
+      hash = "sha256-wYhLpekPxBCP2BkSOby4MF3nUyUf7jpY2mOBuHTyNMs=";
     };
     aarch64-linux-314 = {
-      name = "triton-3.7.1-cp314-cp314-linux_aarch64.whl";
-      url = "https://download.pytorch.org/whl/triton-3.7.1-cp314-cp314-linux_aarch64.whl";
-      hash = "sha256-8JH+hQZXlxxxkfeqW8kDdmmtBF2p036rx1GSatu0Vt4=";
+      name = "triton-3.8.0-cp314-cp314-linux_aarch64.whl";
+      url = "https://download.pytorch.org/whl/triton-3.8.0-cp314-cp314-linux_aarch64.whl";
+      hash = "sha256-9NoIqNpk/evM/u16gz5HPPt8Zw9YWi/h+vjUm+qz4b0=";
     };
   };
 }
