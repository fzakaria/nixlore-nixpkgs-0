From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: 2.4.5 -> 2.5.0
Date: Wed, 09 Dec 2026 09:46:11 +0000
Message-ID: <599771.patch.d5dceda8083a@nixpkgs.nixlore.dev>
In-Reply-To: <599771@nixpkgs.nixlore.dev>
References: <599771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599771/commits/d5dceda8083a91c44278ddd168f95d5b049c8fb9
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anomalyco/opencode/releases/tag/v2.5.0
Diff: https://github.com/anomalyco/opencode/compare/v2.4.5...v2.5.0
---
 pkgs/by-name/op/opencode/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 1cd43ff5c2d3..ad731acde454 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -73,7 +73,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencode";
-  version = "2.4.5";
+  version = "2.5.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "anomalyco";
     repo = "opencode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PnQXm5mhKi014TBzIMDoiueihZO8Sk7FoP2S3Vlqk44=";
+    hash = "sha256-HhubMIgxMr+1YcE5hbUoVdty13DTB0igYtnf0bSzfnc=";
   };
 
   postPatch =
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   bunDeps = fetchBunDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-7AST5zFsGU56SrbnHFiynNE1qPffuaKItPpu44npGUU=";
+    hash = "sha256-6eGoLxuDWXzMIkQnjrVOuhZpIYGApTuR6gcFs9UKXf0=";
   };
 
   nativeBuildInputs = [
