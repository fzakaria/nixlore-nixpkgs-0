From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.datafusion: 54.0.0 -> 55.0.0
Date: Wed, 14 Oct 2026 15:50:11 +0000
Message-ID: <574044.patch.e20f67a7460b@nixpkgs.nixlore.dev>
In-Reply-To: <574044@nixpkgs.nixlore.dev>
References: <574044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574044/commits/e20f67a7460bcfc36f0e4e8c6c37e1d85b0912f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datafusion/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/datafusion/default.nix b/pkgs/development/python-modules/datafusion/default.nix
index 463a91b51168..a9350805aa59 100644
--- a/pkgs/development/python-modules/datafusion/default.nix
+++ b/pkgs/development/python-modules/datafusion/default.nix
@@ -29,7 +29,7 @@
 buildPythonPackage (finalAttrs: {
   pname = "datafusion";
   # WARNING: Ensure rerun-sdk is compatible with this version of datafusion
-  version = "54.0.0";
+  version = "55.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -39,12 +39,12 @@ buildPythonPackage (finalAttrs: {
     tag = finalAttrs.version;
     # Fetch arrow-testing and parquet-testing (tests assets)
     fetchSubmodules = true;
-    hash = "sha256-Kh8w8L3AJCs9a3KA9RHaA0btbJEBdYZge1VK7AX0lX0=";
+    hash = "sha256-IMCMdqOrenmHA06V2Cb/wuQw95Vg+5ozGrG96lxkTuc=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname src version;
-    hash = "sha256-s4+Y2axZKL7wKiw8Z6c12eWAnf1zGPAFFvWS45vFrlo=";
+    hash = "sha256-l1c/drkxnFjYc3PztSP62rTcTM3EH1rDcxaR7nSVkmI=";
   };
 
   nativeBuildInputs = with rustPlatform; [
