From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/59] python3Packages.onnx-graphsurgeon: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:49 +0000
Message-ID: <584769.patch.0cf9388f9325@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/0cf9388f93252839dda5d7b85687dc6b9f53417d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onnx-graphsurgeon/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/onnx-graphsurgeon/default.nix b/pkgs/development/python-modules/onnx-graphsurgeon/default.nix
index 2c39681eae21..fa9bd14ecb4e 100644
--- a/pkgs/development/python-modules/onnx-graphsurgeon/default.nix
+++ b/pkgs/development/python-modules/onnx-graphsurgeon/default.nix
@@ -25,7 +25,6 @@ buildPythonPackage (finalAttrs: {
   # 0.6.2 is only on GitHub; PyPI's latest is 0.6.1 (https://github.com/NVIDIA/TensorRT/issues/4895).
   version = "0.6.2";
   pyproject = true;
-  __structuredAttrs = true;
 
   # cudaPackages.tensorrt-samples's source, the TensorRT OSS release of cudaPackages.tensorrt, so that Nixpkgs has one
   # TensorRT OSS tree
