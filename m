From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] python3Packages.aioesphomeapi: 46.27.0 -> 46.33.0
Date: Thu, 03 Dec 2026 01:24:28 +0000
Message-ID: <596878.patch.01c263b0ba93@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/01c263b0ba93ddc2e5d4ca961f28d43788172401
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/esphome/aioesphomeapi/compare/v46.27.0...v46.33.0

Changelog: https://github.com/esphome/aioesphomeapi/releases/tag/v46.33.0
---
 pkgs/development/python-modules/aioesphomeapi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aioesphomeapi/default.nix b/pkgs/development/python-modules/aioesphomeapi/default.nix
index e13968cf9360..aa07b87e516a 100644
--- a/pkgs/development/python-modules/aioesphomeapi/default.nix
+++ b/pkgs/development/python-modules/aioesphomeapi/default.nix
@@ -29,19 +29,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioesphomeapi";
-  version = "46.27.0"; # must track the major version that home-assistant pins
+  version = "46.33.0"; # must track the major version that home-assistant pins
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "aioesphomeapi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IRV6yZqP56+3JiY84BQHFsuyj+gOO9gCOvj63uzo+IE=";
+    hash = "sha256-Nm0q6WHjGSHOv5pwtjF+F9SE9jxStOwIYYck1+NxcwE=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail 'setuptools>=84.2.0' setuptools
+      --replace-fail 'setuptools>=84.2.1' setuptools
   '';
 
   build-system = [
