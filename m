From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-pangolin: 1.21.1 -> 1.22.0
Date: Fri, 28 Aug 2026 02:15:13 +0000
Message-ID: <557228.patch.03093ccd9b0a@nixpkgs.nixlore.dev>
In-Reply-To: <557228@nixpkgs.nixlore.dev>
References: <557228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557228/commits/03093ccd9b0acd855f3362d3959bc06895b9bd75
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fosrl-pangolin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
index e34fad16e016..2338eb51720d 100644
--- a/pkgs/by-name/fo/fosrl-pangolin/package.nix
+++ b/pkgs/by-name/fo/fosrl-pangolin/package.nix
@@ -36,7 +36,7 @@ in
 
 buildNpmPackage (finalAttrs: {
   pname = "pangolin";
-  version = "1.21.1";
+  version = "1.22.0";
 
   __structuredAttrs = true;
   enableParallelBuilding = true;
@@ -45,12 +45,12 @@ buildNpmPackage (finalAttrs: {
     owner = "fosrl";
     repo = "pangolin";
     tag = finalAttrs.version;
-    hash = "sha256-zfXHev0bN3KVkoiSQ+2WQCgmcCtWi3dib6EiaYmthTo=";
+    hash = "sha256-nbJAy3D8zezdCCl1I56YElTtfp6Y/HB9yt2gQrF+byw=";
   };
 
   nodejs = nodejs_22;
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-9wPn2nSD9VxMyHywrG52WrChsrJ/ctnKGlMZZEymP6A=";
+  npmDepsHash = "sha256-L19ID8gPdp6/nX+jFUEM8UcehGwxl4AfMwCZdwUpyQw=";
 
   nativeBuildInputs = [
     esbuild
