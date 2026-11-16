From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.gdrcopy: 2.6 -> 2.7
Date: Mon, 16 Nov 2026 10:58:06 +0000
Message-ID: <588968.patch.5bdf21085ff8@nixpkgs.nixlore.dev>
In-Reply-To: <588968@nixpkgs.nixlore.dev>
References: <588968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588968/commits/5bdf21085ff8d61cc3dcb700e5539cea7a614a54
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/gdrcopy/compare/v2.6...v2.7
---
 pkgs/development/cuda-modules/packages/gdrcopy.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/gdrcopy.nix b/pkgs/development/cuda-modules/packages/gdrcopy.nix
index 459664106d62..561b9daa08b8 100644
--- a/pkgs/development/cuda-modules/packages/gdrcopy.nix
+++ b/pkgs/development/cuda-modules/packages/gdrcopy.nix
@@ -22,13 +22,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   # NOTE: Depends on the CUDA package set, so use cudaNamePrefix.
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "gdrcopy";
-  version = "2.6";
+  version = "2.7";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "gdrcopy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Waq/Of0LcLDqyaWaU47lorJcG30CijcdTsvf9nMqgrg=";
+    hash = "sha256-FJ6vF/nzehfCv1ft2zT3OQzazfSpgifB5umhtk1FgwQ=";
   };
 
   outputs = [ "out" ];
@@ -108,6 +108,7 @@ backendStdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Fast GPU memory copy library based on NVIDIA GPUDirect RDMA technology";
     homepage = "https://github.com/NVIDIA/gdrcopy";
+    changelog = "https://github.com/NVIDIA/gdrcopy/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = licenses.mit;
     platforms = [
       "aarch64-linux"
