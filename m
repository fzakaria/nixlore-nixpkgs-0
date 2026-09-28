From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cuda_nvdisasm: set meta.mainProgram
Date: Mon, 28 Sep 2026 05:25:48 +0000
Message-ID: <567741.patch.dcb658e33994@nixpkgs.nixlore.dev>
In-Reply-To: <567741@nixpkgs.nixlore.dev>
References: <567741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567741/commits/dcb658e33994db940b21ef1ec83364559dc6eb97
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/cuda-modules/packages/cuda_nvdisasm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/cuda-modules/packages/cuda_nvdisasm.nix b/pkgs/development/cuda-modules/packages/cuda_nvdisasm.nix
index 981a0ce420a7..96530a119d88 100644
--- a/pkgs/development/cuda-modules/packages/cuda_nvdisasm.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_nvdisasm.nix
@@ -14,5 +14,6 @@ buildRedist {
       also does control flow analysis to annotate jump/branch targets and makes the output easier to read.
     '';
     homepage = "https://docs.nvidia.com/cuda/cuda-binary-utilities#nvdisasm";
+    mainProgram = "nvdisasm";
   };
 }
