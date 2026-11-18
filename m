From: "mcnesium" <git@mcnesium.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-pangolin: 1.24.0 -> 1.26.0
Date: Wed, 18 Nov 2026 19:44:48 +0000
Message-ID: <590045.patch.0fbca2ebf7d5@nixpkgs.nixlore.dev>
In-Reply-To: <590045@nixpkgs.nixlore.dev>
References: <590045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590045/commits/0fbca2ebf7d523dbe8ed00a83176c0a063addd4f
X-GitHub-Login: mcnesium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fosrl/pangolin/compare/1.24.0...1.26.0

Changelog: https://github.com/fosrl/pangolin/releases/tag/1.26.0
---
 pkgs/by-name/fo/fosrl-pangolin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
index ae1fdcc9569c..d5408f392c7f 100644
--- a/pkgs/by-name/fo/fosrl-pangolin/package.nix
+++ b/pkgs/by-name/fo/fosrl-pangolin/package.nix
@@ -37,7 +37,7 @@ in
 
 buildNpmPackage (finalAttrs: {
   pname = "pangolin";
-  version = "1.24.0";
+  version = "1.26.0";
 
   __structuredAttrs = true;
   enableParallelBuilding = true;
@@ -46,12 +46,12 @@ buildNpmPackage (finalAttrs: {
     owner = "fosrl";
     repo = "pangolin";
     tag = finalAttrs.version;
-    hash = "sha256-EYyqT7yDz1KpkCyb1niOZcSNxkRMJ6LXjuAcXPhemgM=";
+    hash = "sha256-DZzVkgaoCumTs1Y6Zq1uju7FvdFIA3XNWVMTIicrcTU=";
   };
 
   nodejs = nodejs_22;
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-nWlIy+1m6IJuGaXV3U1ampTL9Xvxj7jONuJ0ecGAU3g=";
+  npmDepsHash = "sha256-8lb2VpPhDGVquibcX5T41xnRQ7sueLlOj11Eiawd8d8=";
   npmFlags = [ "--legacy-peer-deps" ];
 
   nativeBuildInputs = [
