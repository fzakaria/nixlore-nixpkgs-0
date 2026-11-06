From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.nvtx: 3.6.0 -> 3.7.0
Date: Fri, 06 Nov 2026 19:49:32 +0000
Message-ID: <584138.patch.df8cfcdecc0f@nixpkgs.nixlore.dev>
In-Reply-To: <584138@nixpkgs.nixlore.dev>
References: <584138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584138/commits/df8cfcdecc0faefa9e1fe771902f579752a28f25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/nvtx/source.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/nvtx/source.nix b/pkgs/development/cuda-modules/packages/nvtx/source.nix
index 544b2be3beaa..6d5cf7d32c4a 100644
--- a/pkgs/development/cuda-modules/packages/nvtx/source.nix
+++ b/pkgs/development/cuda-modules/packages/nvtx/source.nix
@@ -22,13 +22,13 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "nvtx";
-  version = "3.6.0";
+  version = "3.7.0";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "NVTX";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YyGZlP5rhU6bfViv3tSyXfak6fuE7zEzxVimzwS3IoI=";
+    hash = "sha256-v6if5LMGYNTGHgCx0n3atNV5HNTtIZiFTbgykVlOaas=";
   };
 
   # NOTE: The include output matches the layout of the redistributable.
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     # The Python package (python3Packages.nvtx) is built from python/ in the same source. It is versioned independently
     # of the C/C++ API; its version is in python/pyproject.toml.
-    pythonVersion = "0.2.16";
+    pythonVersion = "0.2.17";
 
     tests = {
       upstream = callPackage ./tests/upstream.nix { nvtx = finalAttrs.finalPackage; };
