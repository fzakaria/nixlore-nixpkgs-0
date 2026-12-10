From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vega-cli: 6.4.0 -> 6.4.2
Date: Thu, 10 Dec 2026 21:06:12 +0000
Message-ID: <600498.patch.31185313064e@nixpkgs.nixlore.dev>
In-Reply-To: <600498@nixpkgs.nixlore.dev>
References: <600498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600498/commits/31185313064edad7c87151e65ed5835c27fbe9d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210210612.ZkBAgI7nkyXiT7sBSoVXCQB7uwvHpw51RdTI5UWu_es@z>

---
 pkgs/by-name/ve/vega-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/vega-cli/package.nix b/pkgs/by-name/ve/vega-cli/package.nix
index e3d63e3a9d7d..c2a143395234 100644
--- a/pkgs/by-name/ve/vega-cli/package.nix
+++ b/pkgs/by-name/ve/vega-cli/package.nix
@@ -11,13 +11,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "vega-cli";
-  version = "6.4.0";
+  version = "6.4.2";
 
   src = fetchFromGitHub {
     owner = "vega";
     repo = "vega";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1mlVIKWor/omBMNxh862eUS/NOgPAjO1XtrWwCaZnus=";
+    hash = "sha256-0UdLwwRGLcWXVAGP5U838D/aRZ/+yJ3+jl3CwsKupf8=";
   };
 
   postPatch = ''
@@ -31,7 +31,7 @@ buildNpmPackage (finalAttrs: {
     mv lerna.json.tmp lerna.json
   '';
 
-  npmDepsHash = "sha256-GF+1ZCgcKDdcXVMR8neI8URzzrl7KewFbOnTvqcd95c=";
+  npmDepsHash = "sha256-2r2KcX75hVeim9/7rywwJnNnpimB3ropmNRwWH9rF+g=";
 
   npmWorkspace = "vega-cli";
 
