From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.comfyui-workflow-templates-core: 0.3.337 -> 0.3.359
Date: Fri, 14 Aug 2026 06:11:10 +0000
Message-ID: <552537.patch.7e21f3fca614@nixpkgs.nixlore.dev>
In-Reply-To: <552537@nixpkgs.nixlore.dev>
References: <552537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552537/commits/7e21f3fca6143574e18fd827b8845bb20679adb1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../comfyui-workflow-templates-core/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/comfyui-workflow-templates-core/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates-core/default.nix
index 3c410e7837c5..865a778137c6 100644
--- a/pkgs/development/python-modules/comfyui-workflow-templates-core/default.nix
+++ b/pkgs/development/python-modules/comfyui-workflow-templates-core/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "comfyui-workflow-templates-core";
-  version = "0.3.337";
+  version = "0.3.359";
   pyproject = true;
 
   src = fetchPypi {
     pname = "comfyui_workflow_templates_core";
     inherit (finalAttrs) version;
-    hash = "sha256-JqN1DwmBwar8gT5U4FP7/W5e6YQTLqlgcM1fOl9l2fM=";
+    hash = "sha256-j/lZ3tBiCE/HNn4xCNOoBESU0SzqZ+/ThsSFRn0GC8U=";
   };
 
   build-system = [ setuptools ];
