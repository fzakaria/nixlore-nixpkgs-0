From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.comfyui-frontend-package: 1.51.10 -> 1.54.7
Date: Fri, 14 Aug 2026 06:17:34 +0000
Message-ID: <552541.patch.f729fbf41456@nixpkgs.nixlore.dev>
In-Reply-To: <552541@nixpkgs.nixlore.dev>
References: <552541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552541/commits/f729fbf4145677602fed5341fa202e8d3d99d3f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/comfyui-frontend-package/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/comfyui-frontend-package/default.nix b/pkgs/development/python-modules/comfyui-frontend-package/default.nix
index cbedaaf27df9..e64f6810c365 100644
--- a/pkgs/development/python-modules/comfyui-frontend-package/default.nix
+++ b/pkgs/development/python-modules/comfyui-frontend-package/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "comfyui-frontend-package";
-  version = "1.51.10";
+  version = "1.54.7";
   pyproject = true;
 
   src = fetchPypi {
     pname = "comfyui_frontend_package";
     inherit (finalAttrs) version;
-    hash = "sha256-li4bsdMGeQawCcYLyys1vL2ux0YCFyuXJ0Ww+ymNjcc=";
+    hash = "sha256-WfUz/UH9pEjjC927AJEajKJsogCc/7ifb2BbdX8sL+g=";
   };
 
   build-system = [ setuptools ];
