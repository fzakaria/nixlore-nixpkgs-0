From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cudnn-frontend: 1.33.0 -> 1.34.0
Date: Fri, 04 Dec 2026 06:47:51 +0000
Message-ID: <597368.patch.314bc40368c4@nixpkgs.nixlore.dev>
In-Reply-To: <597368@nixpkgs.nixlore.dev>
References: <597368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597368/commits/314bc40368c4c1fd0440e5c7b2d82afc126a26b1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/cudnn-frontend/compare/v1.33.0...v1.34.0

Changelog: https://github.com/NVIDIA/cudnn-frontend/releases/tag/v1.34.0
---
 .../cuda-modules/packages/cudnn-frontend/package.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
index 9a3b8fedfef7..f29e81e8a8ae 100644
--- a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
@@ -35,13 +35,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
 
   pname = "cudnn-frontend";
-  version = "1.33.0";
+  version = "1.34.0";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cudnn-frontend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-x6DfScM6t7Yi/YTQyUeUSzogeqfJdyMCByhX4EMcwqw=";
+    hash = "sha256-SSerRbEFy+f1Z5sMY3XOgwnjmtv1iOo0VIEiXSnSAyA=";
   };
 
   # nlohmann_json should be the only vendored dependency.
