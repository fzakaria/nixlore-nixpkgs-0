From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/39] python3Packages.comfyui-frontend-package: 1.29.1 -> 1.41.9
Date: Wed, 10 Sep 2025 17:58:23 +0000
Message-ID: <441841.patch.16561d621f81@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/16561d621f81ab8bfaa54e38351079b8036208a7
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Comfy-Org/ComfyUI_frontend/compare/v1.29.1...v1.41.9
---
 .../python-modules/comfyui-frontend-package/default.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/comfyui-frontend-package/default.nix b/pkgs/development/python-modules/comfyui-frontend-package/default.nix
index ea855eb3f089..1c1d92045a4c 100644
--- a/pkgs/development/python-modules/comfyui-frontend-package/default.nix
+++ b/pkgs/development/python-modules/comfyui-frontend-package/default.nix
@@ -9,7 +9,7 @@
 }:
 buildPythonPackage rec {
   pname = "comfyui-frontend-package";
-  version = "1.29.1";
+  version = "1.41.9";
   format = "setuptools";
 
   disabled = pythonOlder "3.9";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "Comfy-Org";
     repo = "ComfyUI_frontend";
     rev = "v${version}";
-    hash = "sha256-YBi60kAtbNhAlnv/aEjtYaJI0LE/6HqeB9q6UWGTdSQ=";
+    hash = "sha256-2gr4fOIGYSXZfyTraPgNL7NY2WeDsCvHEKOc31qAb2E=";
   };
 
   # used by setup.py
@@ -32,7 +32,7 @@ buildPythonPackage rec {
   pnpmDeps = pnpm_10.fetchDeps {
     inherit pname version src;
     fetcherVersion = 2;
-    hash = "sha256-H9TiIxNdMfGP6PSClxNjkisb2G0f6AbxV1X9iAZAr1M=";
+    hash = "sha256-mUE6G0dBwPjzjbITVwNzWQyxyoMiGL2H7VTECUazdsY=";
   };
 
   nativeBuildInputs = [
