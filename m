From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/39] python3Packages.comfyui-workflow-templates: 0.1.86 -> 0.1.95
Date: Wed, 10 Sep 2025 17:58:18 +0000
Message-ID: <441841.patch.438c69737390@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/438c6973739047212ba5a9f7750be4dcbf28c139
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Comfy-Org/workflow_templates/compare/v0.1.86...v0.1.95
---
 .../python-modules/comfyui-workflow-templates/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/comfyui-workflow-templates/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
index a68aee56f7a8..852208967d40 100644
--- a/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
+++ b/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
@@ -8,14 +8,14 @@
 }:
 buildPythonPackage rec {
   pname = "comfyui-workflow-templates";
-  version = "0.1.86";
+  version = "0.1.95";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Comfy-Org";
     repo = "workflow_templates";
     rev = "v${version}";
-    hash = "sha256-hMoo52yXcycDOQFtQjY/AFHeDgl7V2nsGILSeJ3hR5c=";
+    hash = "sha256-apEMYNTccMXIQ852Lt/edVNfme8diX20nfUEp9ofgso=";
   };
 
   build-system = [ setuptools ];
