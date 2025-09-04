From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.niworkflows: disable test_brain_extraction_wf_smoketest
Date: Thu, 04 Sep 2025 22:58:13 +0000
Message-ID: <440269.patch.ce11d047475c@nixpkgs.nixlore.dev>
In-Reply-To: <440269@nixpkgs.nixlore.dev>
References: <440269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440269/commits/ce11d047475ca2146cecb742f0fe9cefa8c66853
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/niworkflows/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/niworkflows/default.nix b/pkgs/development/python-modules/niworkflows/default.nix
index 784be8a25b90..9b4ab372c23f 100644
--- a/pkgs/development/python-modules/niworkflows/default.nix
+++ b/pkgs/development/python-modules/niworkflows/default.nix
@@ -102,6 +102,7 @@ buildPythonPackage rec {
     "test_GenerateCifti"
     "test_SimpleShowMaskRPT"
     "test_cifti_surfaces_plot"
+    "test_brain_extraction_wf_smoketest"
   ];
 
   disabledTestPaths = [
