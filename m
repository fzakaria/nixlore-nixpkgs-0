From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/39] python3Packages.comfyui-workflow-templates: 0.1.75 -> 0.1.86
Date: Wed, 10 Sep 2025 17:58:15 +0000
Message-ID: <441841.patch.3c4b0e0a54ec@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/3c4b0e0a54ec23efcb081f6a169f1698b469c423
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Comfy-Org/workflow_templates/compare/v0.1.75...v0.1.86
---
 .../python-modules/comfyui-workflow-templates/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/comfyui-workflow-templates/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
index 5e2907a5d493..a68aee56f7a8 100644
--- a/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
+++ b/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
@@ -8,14 +8,14 @@
 }:
 buildPythonPackage rec {
   pname = "comfyui-workflow-templates";
-  version = "0.1.75";
+  version = "0.1.86";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Comfy-Org";
     repo = "workflow_templates";
     rev = "v${version}";
-    hash = "sha256-bRoNTH89DvxBWMOYaWdFfftFBlUXnMm8fkFTyOxxIvc=";
+    hash = "sha256-hMoo52yXcycDOQFtQjY/AFHeDgl7V2nsGILSeJ3hR5c=";
   };
 
   build-system = [ setuptools ];
