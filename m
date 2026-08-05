From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ngff-zarr: 0.39.0 -> 0.41.0
Date: Wed, 05 Aug 2026 07:58:38 +0000
Message-ID: <549436.patch.1fd47b239646@nixpkgs.nixlore.dev>
In-Reply-To: <549436@nixpkgs.nixlore.dev>
References: <549436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549436/commits/1fd47b239646cc249c3fc15f224cf7682a5c8f30
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fideus-labs/ngff-zarr/compare/py-v0.39.0...py-v0.41.0

Changelog: https://github.com/fideus-labs/ngff-zarr/releases/tag/py-v0.41.0
---
 pkgs/development/python-modules/ngff-zarr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ngff-zarr/default.nix b/pkgs/development/python-modules/ngff-zarr/default.nix
index ee2e08bb3d51..7813e651d3ce 100644
--- a/pkgs/development/python-modules/ngff-zarr/default.nix
+++ b/pkgs/development/python-modules/ngff-zarr/default.nix
@@ -43,7 +43,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ngff-zarr";
-  version = "0.39.0";
+  version = "0.41.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -51,7 +51,7 @@ buildPythonPackage (finalAttrs: {
     owner = "fideus-labs";
     repo = "ngff-zarr";
     tag = "py-v${finalAttrs.version}";
-    hash = "sha256-ukr/P1I9Y6eu7yP6LyUcxAG02vNvmI3OhVKiibSi2Rs=";
+    hash = "sha256-8kf3ycK9RpRPVYA5gkNKaXtPKz7FSXwuI7MDnCWZBXM=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/py/";
