From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.nccl-tests: 2.19.7 -> 2.20.0
Date: Mon, 07 Sep 2026 09:15:04 +0000
Message-ID: <560816.patch.e06c234460ee@nixpkgs.nixlore.dev>
In-Reply-To: <560816@nixpkgs.nixlore.dev>
References: <560816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560816/commits/e06c234460ee1ed770bec67785bff72670defdcf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/nccl-tests.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/nccl-tests.nix b/pkgs/development/cuda-modules/packages/nccl-tests.nix
index 0cc332fb7b82..4142226dfd5e 100644
--- a/pkgs/development/cuda-modules/packages/nccl-tests.nix
+++ b/pkgs/development/cuda-modules/packages/nccl-tests.nix
@@ -30,13 +30,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   # NOTE: Depends on the CUDA package set, so use cudaNamePrefix.
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "nccl-tests";
-  version = "2.19.7";
+  version = "2.20.0";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "nccl-tests";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-zlX9kZwDByCs4bT7ABK9fqszJRNIP168oNAkQhzCHLo=";
+    hash = "sha256-gy901+Hd0gV47Ca61/QKPUHpiMl0WSrz3azN2E0YdAA=";
   };
 
   postPatch = ''
