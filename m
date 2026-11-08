From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/59] python3Packages.nvidia-cutlass-operators: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:44 +0000
Message-ID: <584769.patch.6cb93f54454a@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/6cb93f54454a797af0f2fdfd5991c3fdeff5f3a8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nvidia-cutlass-operators/default.nix          | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/nvidia-cutlass-operators/default.nix b/pkgs/development/python-modules/nvidia-cutlass-operators/default.nix
index 8e261b91d597..7b1b9e827b1e 100644
--- a/pkgs/development/python-modules/nvidia-cutlass-operators/default.nix
+++ b/pkgs/development/python-modules/nvidia-cutlass-operators/default.nix
@@ -54,7 +54,6 @@ buildPythonPackage (finalAttrs: {
   # the same change.
   version = "0.3.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   # cudaPackages.cutlass's source, so that Nixpkgs has one CUTLASS
   inherit (cudaPackages.cutlass) src;
