From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.libnvshmem: 3.7.2-0 -> 3.8.0-0
Date: Tue, 13 Oct 2026 11:40:52 +0000
Message-ID: <573571.patch.7aa2bae44630@nixpkgs.nixlore.dev>
In-Reply-To: <573571@nixpkgs.nixlore.dev>
References: <573571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573571/commits/7aa2bae44630c0511daf64fbcb3a0353da8f9fd3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/nvshmem/compare/v3.7.2-0...v3.8.0-0

Changelog: https://github.com/NVIDIA/nvshmem/releases/tag/v3.8.0-0
---
 pkgs/development/cuda-modules/packages/libnvshmem.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/libnvshmem.nix b/pkgs/development/cuda-modules/packages/libnvshmem.nix
index 32fda0798600..13bdaef32634 100644
--- a/pkgs/development/cuda-modules/packages/libnvshmem.nix
+++ b/pkgs/development/cuda-modules/packages/libnvshmem.nix
@@ -64,13 +64,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   # NOTE: Depends on the CUDA package set, so use cudaNamePrefix.
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "libnvshmem";
-  version = "3.7.2-0";
+  version = "3.8.0-0";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "nvshmem";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PK/BsXBHGL0jnhVhQAC6WRZ5F8Mz3W02OCIoHlcSZg0=";
+    hash = "sha256-Md2MGj0MB8O3o5KjDhYQzeeu6XH6R7JowaCQA6gF3rk=";
   };
 
   outputs = [ "out" ];
