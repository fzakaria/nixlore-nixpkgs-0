From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ttp-templates: 0.5.8 -> 0.5.9
Date: Sat, 15 Aug 2026 20:44:16 +0000
Message-ID: <553109.patch.b7fa7036f579@nixpkgs.nixlore.dev>
In-Reply-To: <553109@nixpkgs.nixlore.dev>
References: <553109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553109/commits/b7fa7036f579543bf1fc3c8bd9d79c020721687f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dmulyalin/ttp_templates/releases/tag/0.5.9
---
 .../development/python-modules/ttp-templates/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/ttp-templates/default.nix b/pkgs/development/python-modules/ttp-templates/default.nix
index 26139e8e4e1c..6ec517d32208 100644
--- a/pkgs/development/python-modules/ttp-templates/default.nix
+++ b/pkgs/development/python-modules/ttp-templates/default.nix
@@ -4,27 +4,22 @@
   fetchFromGitHub,
   poetry-core,
   pydantic,
-  pyprojectVersionPatchHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "ttp-templates";
-  version = "0.5.8";
+  version = "0.5.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dmulyalin";
     repo = "ttp_templates";
     tag = finalAttrs.version;
-    hash = "sha256-W6F0/CGm713HhCtgqv+tEDm5mlkx0JJRmnUc9j+Fnvs=";
+    hash = "sha256-AWEEwvrNap+XivFKi1XubXmPLQMaOifT/e+mk3wXoNc=";
   };
 
   build-system = [ poetry-core ];
 
-  nativeBuildInputs = [
-    pyprojectVersionPatchHook
-  ];
-
   dependencies = [ pydantic ];
 
   postPatch = ''
