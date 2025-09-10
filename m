From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/39] python3Packages.comfyui-frontend-package: 1.27.2 -> 1.28.2
Date: Wed, 10 Sep 2025 17:58:16 +0000
Message-ID: <441841.patch.70326878e12a@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/70326878e12a53bf0b70fe84c7d7d9a54079224b
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Comfy-Org/ComfyUI_frontend/compare/v1.27.2...v1.28.2
---
 .../python-modules/comfyui-frontend-package/default.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/comfyui-frontend-package/default.nix b/pkgs/development/python-modules/comfyui-frontend-package/default.nix
index 134296733653..a5c45042ac13 100644
--- a/pkgs/development/python-modules/comfyui-frontend-package/default.nix
+++ b/pkgs/development/python-modules/comfyui-frontend-package/default.nix
@@ -9,7 +9,7 @@
 }:
 buildPythonPackage rec {
   pname = "comfyui-frontend-package";
-  version = "1.27.2";
+  version = "1.28.2";
   format = "setuptools";
 
   disabled = pythonOlder "3.9";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "Comfy-Org";
     repo = "ComfyUI_frontend";
     rev = "v${version}";
-    hash = "sha256-LQo0QtbUwrAcVFlGUVsDn2KUkFtuNSnQ+smFhgy9IUk=";
+    hash = "sha256-tLjf5TvgrkSK5WVsCUilfHjx6bOOV9mHA7ATqUvgRq8=";
   };
 
   # used by setup.py
@@ -32,7 +32,7 @@ buildPythonPackage rec {
   pnpmDeps = pnpm_10.fetchDeps {
     inherit pname version src;
     fetcherVersion = 2;
-    hash = "sha256-1yybYPgryuqc+PMwU0DRN+3chjKMWXjjnWaRO0U/Ilw=";
+    hash = "sha256-lw0HR9JjA08Fy3hemh2gfcWoin5P961kNdwG9tfbwes=";
   };
 
   nativeBuildInputs = [
