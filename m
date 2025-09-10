From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/39] python3Packages.comfyui-frontend-package: 1.41.9 -> 1.42.2
Date: Wed, 10 Sep 2025 17:58:38 +0000
Message-ID: <441841.patch.81becef8895d@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/81becef8895d06f28022845acf6f88e0ab1fa186
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Comfy-Org/ComfyUI_frontend/compare/v1.41.9...v1.42.2
---
 .../python-modules/comfyui-frontend-package/default.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/comfyui-frontend-package/default.nix b/pkgs/development/python-modules/comfyui-frontend-package/default.nix
index 5b26ef12cc38..dd3f05e80553 100644
--- a/pkgs/development/python-modules/comfyui-frontend-package/default.nix
+++ b/pkgs/development/python-modules/comfyui-frontend-package/default.nix
@@ -11,7 +11,7 @@
 }:
 buildPythonPackage rec {
   pname = "comfyui-frontend-package";
-  version = "1.41.9";
+  version = "1.42.2";
   format = "setuptools";
 
   disabled = pythonOlder "3.9";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "Comfy-Org";
     repo = "ComfyUI_frontend";
     rev = "v${version}";
-    hash = "sha256-2gr4fOIGYSXZfyTraPgNL7NY2WeDsCvHEKOc31qAb2E=";
+    hash = "sha256-2aPnZf9sCx1oi/kiN4XPretV8Zhz2KJFw5vvXnBpUv4=";
   };
 
   # used by setup.py
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   pnpmDeps = fetchPnpmDeps {
     inherit pname version src;
     fetcherVersion = 2;
-    hash = "sha256-mUE6G0dBwPjzjbITVwNzWQyxyoMiGL2H7VTECUazdsY=";
+    hash = "sha256-jt7uv86j7KGpS8IqZz/T6HFLzvcNh9aOvVoSHxRR91M=";
   };
 
   nativeBuildInputs = [
