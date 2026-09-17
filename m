From: "mcnesium" <git@mcnesium.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-pangolin: 1.21.1 -> 1.23.0
Date: Thu, 17 Sep 2026 07:09:59 +0000
Message-ID: <564125.patch.e61f21f5cf06@nixpkgs.nixlore.dev>
In-Reply-To: <564125@nixpkgs.nixlore.dev>
References: <564125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564125/commits/e61f21f5cf06914883d16e5327b9c68f4b282f54
X-GitHub-Login: mcnesium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fosrl/pangolin/compare/1.21.1...1.23.0

Changelog: https://github.com/fosrl/pangolin/releases/tag/1.23.0
---
 pkgs/by-name/fo/fosrl-pangolin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
index e34fad16e016..73a9a6d59fcf 100644
--- a/pkgs/by-name/fo/fosrl-pangolin/package.nix
+++ b/pkgs/by-name/fo/fosrl-pangolin/package.nix
@@ -36,7 +36,7 @@ in
 
 buildNpmPackage (finalAttrs: {
   pname = "pangolin";
-  version = "1.21.1";
+  version = "1.23.0";
 
   __structuredAttrs = true;
   enableParallelBuilding = true;
@@ -45,12 +45,12 @@ buildNpmPackage (finalAttrs: {
     owner = "fosrl";
     repo = "pangolin";
     tag = finalAttrs.version;
-    hash = "sha256-zfXHev0bN3KVkoiSQ+2WQCgmcCtWi3dib6EiaYmthTo=";
+    hash = "sha256-RMyjeU4KK9CwR74STeELcAMaumAY9L7m2YvtFaHcP3g=";
   };
 
   nodejs = nodejs_22;
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-9wPn2nSD9VxMyHywrG52WrChsrJ/ctnKGlMZZEymP6A=";
+  npmDepsHash = "sha256-nWlIy+1m6IJuGaXV3U1ampTL9Xvxj7jONuJ0ecGAU3g=";
 
   nativeBuildInputs = [
     esbuild
