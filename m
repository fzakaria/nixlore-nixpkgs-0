From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/39] python3Packages.comfyui-workflow-templates: 0.9.4 -> 0.9.13
Date: Wed, 10 Sep 2025 17:58:37 +0000
Message-ID: <441841.patch.6f8c74e6b428@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/6f8c74e6b42821c5e559267ac15d76a8eba24d22
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Comfy-Org/workflow_templates/compare/v0.9.4...v0.9.13
---
 .../python-modules/comfyui-workflow-templates/default.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/comfyui-workflow-templates/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
index b8b28401999d..9962765278ac 100644
--- a/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
+++ b/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
@@ -12,7 +12,7 @@ let
     owner = "Comfy-Org";
     repo = "workflow_templates";
     rev = "v${version}";
-    hash = "sha256-d78HMrQtKzUHGsYfaaJbIrIe/FhV3VBxFR4g8cQC5vE=";
+    hash = "sha256-/Nxvfmxopq1TzASOS8o8lDKY+wqZuw6cfmAlvEaGOg0=";
   };
 
   # TODO: cleanup, de-dupe
@@ -55,14 +55,14 @@ let
 in
 buildPythonPackage rec {
   pname = "comfyui-workflow-templates";
-  version = "0.9.4";
+  version = "0.9.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Comfy-Org";
     repo = "workflow_templates";
     rev = "v${version}";
-    hash = "sha256-d78HMrQtKzUHGsYfaaJbIrIe/FhV3VBxFR4g8cQC5vE=";
+    hash = "sha256-/Nxvfmxopq1TzASOS8o8lDKY+wqZuw6cfmAlvEaGOg0=";
   };
 
   build-system = [
