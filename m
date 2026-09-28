From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cuda_cuobjdump: set meta.mainProgram
Date: Mon, 28 Sep 2026 05:26:46 +0000
Message-ID: <567742.patch.eb32b5a3d404@nixpkgs.nixlore.dev>
In-Reply-To: <567742@nixpkgs.nixlore.dev>
References: <567742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567742/commits/eb32b5a3d404181be06e4f823de06dd3a72af950
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/cuda-modules/packages/cuda_cuobjdump.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/cuda-modules/packages/cuda_cuobjdump.nix b/pkgs/development/cuda-modules/packages/cuda_cuobjdump.nix
index 754c70915497..d534a0873cb1 100644
--- a/pkgs/development/cuda-modules/packages/cuda_cuobjdump.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_cuobjdump.nix
@@ -13,5 +13,6 @@ buildRedist {
       ptx text from host binaries.
     '';
     homepage = "https://docs.nvidia.com/cuda/cuda-binary-utilities#cuobjdump";
+    mainProgram = "cuobjdump";
   };
 }
