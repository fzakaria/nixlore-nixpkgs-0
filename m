From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.nvimgcodec: 0.10.0 -> 0.10.1
Date: Sat, 21 Nov 2026 14:47:48 +0000
Message-ID: <591348.patch.195795de5707@nixpkgs.nixlore.dev>
In-Reply-To: <591348@nixpkgs.nixlore.dev>
References: <591348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591348/commits/195795de570724fbe85a6dbd87b5f48ea81ecdb2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/nvimgcodec.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/nvimgcodec.nix b/pkgs/development/cuda-modules/packages/nvimgcodec.nix
index 21d4a99f4506..4e8300b4a4a6 100644
--- a/pkgs/development/cuda-modules/packages/nvimgcodec.nix
+++ b/pkgs/development/cuda-modules/packages/nvimgcodec.nix
@@ -30,13 +30,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   # NOTE: Depends on the CUDA package set, so use cudaNamePrefix.
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "nvimgcodec";
-  version = "0.10.0";
+  version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "nvImageCodec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3k/xZutiSqDkmDT1pSmDX8YwDDnYp7VgfUx1loWW9a8=";
+    hash = "sha256-7ROY34GLX9N2e1DdvbuNxIcFuvh6K+LaHEHWDAFycus=";
   };
 
   # Use the NVTX and Boost.Preprocessor headers of Nixpkgs instead of the submodules (external/NVTX and
