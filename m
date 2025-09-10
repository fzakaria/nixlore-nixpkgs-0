From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/39] python3Packages.comfyui-workflow-templates: 0.9.13 -> 0.10.1
Date: Wed, 10 Sep 2025 17:58:43 +0000
Message-ID: <441841.patch.cbaeede92cbb@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/cbaeede92cbba02006435b77f68c1d79f7bcbf55
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/comfyui-workflow-templates/default.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/comfyui-workflow-templates/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
index 9962765278ac..4fc33fddad34 100644
--- a/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
+++ b/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
@@ -12,7 +12,7 @@ let
     owner = "Comfy-Org";
     repo = "workflow_templates";
     rev = "v${version}";
-    hash = "sha256-/Nxvfmxopq1TzASOS8o8lDKY+wqZuw6cfmAlvEaGOg0=";
+    hash = "sha256-LnLO9hnVZ6wf09DYvslqJum4C5mYKcrwWjP4EJr5QoU=";
   };
 
   # TODO: cleanup, de-dupe
@@ -55,14 +55,14 @@ let
 in
 buildPythonPackage rec {
   pname = "comfyui-workflow-templates";
-  version = "0.9.13";
+  version = "0.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Comfy-Org";
     repo = "workflow_templates";
     rev = "v${version}";
-    hash = "sha256-/Nxvfmxopq1TzASOS8o8lDKY+wqZuw6cfmAlvEaGOg0=";
+    hash = "sha256-LnLO9hnVZ6wf09DYvslqJum4C5mYKcrwWjP4EJr5QoU=";
   };
 
   build-system = [
