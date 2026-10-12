From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.libnvshmem: 3.6.5-0 -> 3.7.2-0
Date: Mon, 12 Oct 2026 04:32:45 +0000
Message-ID: <573069.patch.c60bb48b0d28@nixpkgs.nixlore.dev>
In-Reply-To: <573069@nixpkgs.nixlore.dev>
References: <573069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573069/commits/c60bb48b0d28dec15586de81d4c66a12f8c29b85
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/NVIDIA/nvshmem/releases/tag/v3.7.2-0

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/development/cuda-modules/packages/libnvshmem.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/libnvshmem.nix b/pkgs/development/cuda-modules/packages/libnvshmem.nix
index a5c4ddb7ae3f..32fda0798600 100644
--- a/pkgs/development/cuda-modules/packages/libnvshmem.nix
+++ b/pkgs/development/cuda-modules/packages/libnvshmem.nix
@@ -64,13 +64,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   # NOTE: Depends on the CUDA package set, so use cudaNamePrefix.
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "libnvshmem";
-  version = "3.6.5-0";
+  version = "3.7.2-0";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "nvshmem";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2E3/WGbg6srT/e3ykK0qxTy1ZlJ9JGGLlergG0ITwTY=";
+    hash = "sha256-PK/BsXBHGL0jnhVhQAC6WRZ5F8Mz3W02OCIoHlcSZg0=";
   };
 
   outputs = [ "out" ];
