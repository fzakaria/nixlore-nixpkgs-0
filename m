From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cudnn-frontend: 1.30.0 -> 1.31.0
Date: Thu, 08 Oct 2026 22:08:18 +0000
Message-ID: <571893.patch.1bff2b6b1e95@nixpkgs.nixlore.dev>
In-Reply-To: <571893@nixpkgs.nixlore.dev>
References: <571893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571893/commits/1bff2b6b1e95019fbd5668ffb4b5de1214ef4ab7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/cudnn-frontend/compare/v1.30.0...v1.31.0

Changelog: https://github.com/NVIDIA/cudnn-frontend/releases/tag/v1.31.0
---
 .../cuda-modules/packages/cudnn-frontend/package.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
index bdae57d4511e..4c20c83c48ee 100644
--- a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
@@ -35,13 +35,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
 
   pname = "cudnn-frontend";
-  version = "1.30.0";
+  version = "1.31.0";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cudnn-frontend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sKSeajPYgHw1shHX7H9Trh10Pnc1UcdqWro1j7jlXB4=";
+    hash = "sha256-/KMprsFaxKdNRJ9APbb+NH7bL1izSayO6l9BVRxOCRE=";
   };
 
   # nlohmann_json should be the only vendored dependency.
