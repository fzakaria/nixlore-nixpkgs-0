From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cudaPackages: fix redistName for NVPL packages
Date: Fri, 30 Jan 2026 14:00:26 +0000
Message-ID: <485339.patch.614732e96d49@nixpkgs.nixlore.dev>
In-Reply-To: <485339@nixpkgs.nixlore.dev>
References: <485339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485339/commits/614732e96d49be866e0072c31669078ca0429f1d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
(cherry picked from commit 64e602559a2e993a3729721e7270433bcbffabae)
---
 pkgs/development/cuda-modules/packages/nvpl_blas.nix      | 2 +-
 pkgs/development/cuda-modules/packages/nvpl_common.nix    | 2 +-
 pkgs/development/cuda-modules/packages/nvpl_fft.nix       | 2 +-
 pkgs/development/cuda-modules/packages/nvpl_lapack.nix    | 2 +-
 pkgs/development/cuda-modules/packages/nvpl_rand.nix      | 2 +-
 pkgs/development/cuda-modules/packages/nvpl_scalapack.nix | 2 +-
 pkgs/development/cuda-modules/packages/nvpl_sparse.nix    | 2 +-
 pkgs/development/cuda-modules/packages/nvpl_tensor.nix    | 2 +-
 8 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/nvpl_blas.nix b/pkgs/development/cuda-modules/packages/nvpl_blas.nix
index 94661a67067d..114bb9a436f8 100644
--- a/pkgs/development/cuda-modules/packages/nvpl_blas.nix
+++ b/pkgs/development/cuda-modules/packages/nvpl_blas.nix
@@ -1,6 +1,6 @@
 { buildRedist }:
 buildRedist {
-  redistName = "cuda";
+  redistName = "nvpl";
   pname = "nvpl_blas";
 
   outputs = [
diff --git a/pkgs/development/cuda-modules/packages/nvpl_common.nix b/pkgs/development/cuda-modules/packages/nvpl_common.nix
index 86330f5187ed..2a391d5f4f36 100644
--- a/pkgs/development/cuda-modules/packages/nvpl_common.nix
+++ b/pkgs/development/cuda-modules/packages/nvpl_common.nix
@@ -1,6 +1,6 @@
 { buildRedist }:
 buildRedist {
-  redistName = "cuda";
+  redistName = "nvpl";
   pname = "nvpl_common";
 
   outputs = [
diff --git a/pkgs/development/cuda-modules/packages/nvpl_fft.nix b/pkgs/development/cuda-modules/packages/nvpl_fft.nix
index 30eb09ff9a11..624eac9d7724 100644
--- a/pkgs/development/cuda-modules/packages/nvpl_fft.nix
+++ b/pkgs/development/cuda-modules/packages/nvpl_fft.nix
@@ -1,6 +1,6 @@
 { buildRedist }:
 buildRedist {
-  redistName = "cuda";
+  redistName = "nvpl";
   pname = "nvpl_fft";
 
   outputs = [
diff --git a/pkgs/development/cuda-modules/packages/nvpl_lapack.nix b/pkgs/development/cuda-modules/packages/nvpl_lapack.nix
index 64637f45d9b5..f51a3c01632a 100644
--- a/pkgs/development/cuda-modules/packages/nvpl_lapack.nix
+++ b/pkgs/development/cuda-modules/packages/nvpl_lapack.nix
@@ -1,6 +1,6 @@
 { buildRedist, nvpl_blas }:
 buildRedist {
-  redistName = "cuda";
+  redistName = "nvpl";
   pname = "nvpl_lapack";
 
   outputs = [
diff --git a/pkgs/development/cuda-modules/packages/nvpl_rand.nix b/pkgs/development/cuda-modules/packages/nvpl_rand.nix
index f65e6f15f0ee..5a5e93f07343 100644
--- a/pkgs/development/cuda-modules/packages/nvpl_rand.nix
+++ b/pkgs/development/cuda-modules/packages/nvpl_rand.nix
@@ -1,6 +1,6 @@
 { buildRedist }:
 buildRedist {
-  redistName = "cuda";
+  redistName = "nvpl";
   pname = "nvpl_rand";
 
   outputs = [
diff --git a/pkgs/development/cuda-modules/packages/nvpl_scalapack.nix b/pkgs/development/cuda-modules/packages/nvpl_scalapack.nix
index d9bf55082b6c..ba9aa0719e4e 100644
--- a/pkgs/development/cuda-modules/packages/nvpl_scalapack.nix
+++ b/pkgs/development/cuda-modules/packages/nvpl_scalapack.nix
@@ -1,6 +1,6 @@
 { buildRedist }:
 buildRedist {
-  redistName = "cuda";
+  redistName = "nvpl";
   pname = "nvpl_scalapack";
 
   outputs = [
diff --git a/pkgs/development/cuda-modules/packages/nvpl_sparse.nix b/pkgs/development/cuda-modules/packages/nvpl_sparse.nix
index 3bd6985e66e0..a3c7e605f628 100644
--- a/pkgs/development/cuda-modules/packages/nvpl_sparse.nix
+++ b/pkgs/development/cuda-modules/packages/nvpl_sparse.nix
@@ -1,6 +1,6 @@
 { buildRedist }:
 buildRedist {
-  redistName = "cuda";
+  redistName = "nvpl";
   pname = "nvpl_sparse";
 
   outputs = [
diff --git a/pkgs/development/cuda-modules/packages/nvpl_tensor.nix b/pkgs/development/cuda-modules/packages/nvpl_tensor.nix
index 177c267465bd..e5ed3fb52144 100644
--- a/pkgs/development/cuda-modules/packages/nvpl_tensor.nix
+++ b/pkgs/development/cuda-modules/packages/nvpl_tensor.nix
@@ -1,6 +1,6 @@
 { buildRedist, nvpl_blas }:
 buildRedist {
-  redistName = "cuda";
+  redistName = "nvpl";
   pname = "nvpl_tensor";
 
   outputs = [
