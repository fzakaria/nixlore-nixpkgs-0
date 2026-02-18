From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Revert "python3Packages.pyobjc-framework-Security: 11.1 -> 12.1"
Date: Wed, 18 Feb 2026 03:03:59 +0000
Message-ID: <491592.patch.43982f86bb81@nixpkgs.nixlore.dev>
In-Reply-To: <491592@nixpkgs.nixlore.dev>
References: <491592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491592/commits/43982f86bb81e4b651578acd1db2857ed206479b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 516742be1e4c9503c28f59e6cc45ef9778996b23.

516742be1e4c9503c28f59e6cc45ef9778996b23
---
 .../python-modules/pyobjc-framework-Security/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyobjc-framework-Security/default.nix b/pkgs/development/python-modules/pyobjc-framework-Security/default.nix
index 2860a0b0fee6..8209ff78bd8d 100644
--- a/pkgs/development/python-modules/pyobjc-framework-Security/default.nix
+++ b/pkgs/development/python-modules/pyobjc-framework-Security/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pyobjc-framework-Security";
-  version = "12.1";
+  version = "11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ronaldoussoren";
     repo = "pyobjc";
     tag = "v${version}";
-    hash = "sha256-mKrn8p6zP53sGCpFjBEWqGNx5MVXcE9x9nlTrzTdPBM=";
+    hash = "sha256-2qPGJ/1hXf3k8AqVLr02fVIM9ziVG9NMrm3hN1de1Us=";
   };
 
   sourceRoot = "${src.name}/pyobjc-framework-Security";
