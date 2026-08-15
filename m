From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] harlequin: 2.8.1 -> 2.9.0
Date: Sat, 15 Aug 2026 09:19:51 +0000
Message-ID: <552922.patch.6a231f0efc5f@nixpkgs.nixlore.dev>
In-Reply-To: <552922@nixpkgs.nixlore.dev>
References: <552922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552922/commits/6a231f0efc5f251d7bceb07c50546a0a50029919
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tconbeer/harlequin/compare/v2.8.1...v2.9.0

Changelog: https://github.com/tconbeer/harlequin/releases/tag/v2.9.0
---
 pkgs/by-name/ha/harlequin/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index 6e6fea53ad75..6e0ea05f5e84 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -13,7 +13,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "harlequin";
-  version = "2.8.1";
+  version = "2.9.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -21,7 +21,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "tconbeer";
     repo = "harlequin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gDK+QpAJzyjIBH1YcoYy7CXSy8yn0OxAc2V1jI/DAUs=";
+    hash = "sha256-3GpchONAU+FAFh82E1vZ2tXqo536qpQaVbECyjnH6K4=";
   };
 
   build-system = with python3Packages; [ hatchling ];
@@ -29,6 +29,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   nativeBuildInputs = [ glibcLocales ];
 
   pythonRelaxDeps = [
+    "click"
     "questionary"
     "tomlkit"
   ];
