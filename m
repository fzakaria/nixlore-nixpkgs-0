From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/39] python3Packages.comfyui-workflow-templates: 0.1.95 -> 0.9.4
Date: Wed, 10 Sep 2025 17:58:22 +0000
Message-ID: <441841.patch.41e3e5f286bc@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/41e3e5f286bc63b70b704700dd8e752b0e6500ff
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Comfy-Org/workflow_templates/compare/v0.1.95...v0.9.4
---
 .../python-modules/comfyui-workflow-templates/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/comfyui-workflow-templates/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
index 852208967d40..66cbb73989c2 100644
--- a/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
+++ b/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
@@ -8,14 +8,14 @@
 }:
 buildPythonPackage rec {
   pname = "comfyui-workflow-templates";
-  version = "0.1.95";
+  version = "0.9.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Comfy-Org";
     repo = "workflow_templates";
     rev = "v${version}";
-    hash = "sha256-apEMYNTccMXIQ852Lt/edVNfme8diX20nfUEp9ofgso=";
+    hash = "sha256-d78HMrQtKzUHGsYfaaJbIrIe/FhV3VBxFR4g8cQC5vE=";
   };
 
   build-system = [ setuptools ];
