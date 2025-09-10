From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/39] python3Packages.comfyui-frontend-package: 1.28.2 -> 1.29.1
Date: Wed, 10 Sep 2025 17:58:19 +0000
Message-ID: <441841.patch.8f5a20135a36@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/8f5a20135a364f6be387c8f349f4201d995e0730
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Comfy-Org/ComfyUI_frontend/compare/v1.28.2...v1.29.1
---
 .../python-modules/comfyui-frontend-package/default.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/comfyui-frontend-package/default.nix b/pkgs/development/python-modules/comfyui-frontend-package/default.nix
index a5c45042ac13..ea855eb3f089 100644
--- a/pkgs/development/python-modules/comfyui-frontend-package/default.nix
+++ b/pkgs/development/python-modules/comfyui-frontend-package/default.nix
@@ -9,7 +9,7 @@
 }:
 buildPythonPackage rec {
   pname = "comfyui-frontend-package";
-  version = "1.28.2";
+  version = "1.29.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.9";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "Comfy-Org";
     repo = "ComfyUI_frontend";
     rev = "v${version}";
-    hash = "sha256-tLjf5TvgrkSK5WVsCUilfHjx6bOOV9mHA7ATqUvgRq8=";
+    hash = "sha256-YBi60kAtbNhAlnv/aEjtYaJI0LE/6HqeB9q6UWGTdSQ=";
   };
 
   # used by setup.py
@@ -32,7 +32,7 @@ buildPythonPackage rec {
   pnpmDeps = pnpm_10.fetchDeps {
     inherit pname version src;
     fetcherVersion = 2;
-    hash = "sha256-lw0HR9JjA08Fy3hemh2gfcWoin5P961kNdwG9tfbwes=";
+    hash = "sha256-H9TiIxNdMfGP6PSClxNjkisb2G0f6AbxV1X9iAZAr1M=";
   };
 
   nativeBuildInputs = [
