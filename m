From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cudaPackages.cutlass: 4.7.1 -> 4.8.1
Date: Sun, 25 Oct 2026 02:02:31 +0000
Message-ID: <578598.patch.e8f16eea8777@nixpkgs.nixlore.dev>
In-Reply-To: <578598@nixpkgs.nixlore.dev>
References: <578598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578598/commits/e8f16eea877788a92c17c31aa74753c3946307e3
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/NVIDIA/cutlass/blob/v4.8.1/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/cuda-modules/packages/cutlass.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cutlass.nix b/pkgs/development/cuda-modules/packages/cutlass.nix
index e1e8d4ee7c08..1e77f13c9c72 100644
--- a/pkgs/development/cuda-modules/packages/cutlass.nix
+++ b/pkgs/development/cuda-modules/packages/cutlass.nix
@@ -46,13 +46,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   # NOTE: Depends on the CUDA package set, so use cudaNamePrefix.
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "cutlass";
-  version = "4.7.1";
+  version = "4.8.1";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cutlass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-z/jASQGRj9fYwgyJKvzWgowG7j2zNKb3xeFUzYwwLQA=";
+    hash = "sha256-Gc3HqRZGTapmCisThmEQQqbn1NenObxGK/bM0rtKaPg=";
   };
 
   # TODO: As a header-only library, we should make sure we have an `include` directory or similar which is not a
