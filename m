From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cudnn-frontend: 1.32.3 -> 1.33.0
Date: Wed, 18 Nov 2026 21:20:42 +0000
Message-ID: <590074.patch.b0ee8a50357c@nixpkgs.nixlore.dev>
In-Reply-To: <590074@nixpkgs.nixlore.dev>
References: <590074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590074/commits/b0ee8a50357ce2e82b7fbe367d3b84db55a1e2bb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/NVIDIA/cudnn-frontend/releases/tag/v1.33.0
---
 .../cuda-modules/packages/cudnn-frontend/package.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
index aa6e3edd0773..9a3b8fedfef7 100644
--- a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
@@ -35,13 +35,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
 
   pname = "cudnn-frontend";
-  version = "1.32.3";
+  version = "1.33.0";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cudnn-frontend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-12+DT85Kknn/WScLMD6U3ldZs+l5UoGnR1xusWT/Mrc=";
+    hash = "sha256-x6DfScM6t7Yi/YTQyUeUSzogeqfJdyMCByhX4EMcwqw=";
   };
 
   # nlohmann_json should be the only vendored dependency.
