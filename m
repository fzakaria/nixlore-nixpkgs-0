From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.torch: add missing ROCm dependencies
Date: Sat, 12 Sep 2026 22:41:47 +0000
Message-ID: <562708.patch.513859b17f36@nixpkgs.nixlore.dev>
In-Reply-To: <562708@nixpkgs.nixlore.dev>
References: <562708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562708/commits/513859b17f360e122fb6107482fcccaa1fe0b93d
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/source/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 583b2050def8..808d6a9780a4 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -210,6 +210,7 @@ let
         rocblas
         rocsparse
         hipsparse
+        hipsparselt
         rocthrust
         rocprim
         hipcub
@@ -227,6 +228,7 @@ let
         rocm-device-libs
         rocm-runtime
         rocm-smi
+        rocshmem
         clr.icd
         hipify
         rocprofiler-sdk
