From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.nccl-tests: 2.21.1 -> 2.22.0
Date: Wed, 25 Nov 2026 08:20:58 +0000
Message-ID: <592924.patch.fb386225fe41@nixpkgs.nixlore.dev>
In-Reply-To: <592924@nixpkgs.nixlore.dev>
References: <592924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592924/commits/fb386225fe413ca829a9d3d153f485b330bed886
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/nccl-tests.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/nccl-tests.nix b/pkgs/development/cuda-modules/packages/nccl-tests.nix
index 24bfd686f93c..427367d09019 100644
--- a/pkgs/development/cuda-modules/packages/nccl-tests.nix
+++ b/pkgs/development/cuda-modules/packages/nccl-tests.nix
@@ -39,13 +39,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   # NOTE: Depends on the CUDA package set, so use cudaNamePrefix.
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "nccl-tests";
-  version = "2.21.1";
+  version = "2.22.0";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "nccl-tests";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-elcboLj+5NWbtOieMsj5skOUsozPPnde2Qs/XN8szwo=";
+    hash = "sha256-GsLJRVesXII9/UuNF9qAU/IQt4qCpfrt+GyJx7cJ3WQ=";
   };
 
   postPatch = ''
