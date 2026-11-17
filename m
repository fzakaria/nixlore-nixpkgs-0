From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.citeproc-py-styles: 0.1.6 -> 0.2.0
Date: Tue, 17 Nov 2026 00:01:51 +0000
Message-ID: <589247.patch.a039ed305111@nixpkgs.nixlore.dev>
In-Reply-To: <589247@nixpkgs.nixlore.dev>
References: <589247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589247/commits/a039ed305111106b47bcdb532dbe47f577391236
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/inveniosoftware/citeproc-py-styles/compare/v0.1.6...v0.2.0

Changelog: https://github.com/inveniosoftware/citeproc-py-styles/releases/tag/v0.2.0
---
 .../python-modules/citeproc-py-styles/default.nix      | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/citeproc-py-styles/default.nix b/pkgs/development/python-modules/citeproc-py-styles/default.nix
index 6c2c8e87ecf4..0b901a1ca75b 100644
--- a/pkgs/development/python-modules/citeproc-py-styles/default.nix
+++ b/pkgs/development/python-modules/citeproc-py-styles/default.nix
@@ -5,28 +5,24 @@
   hatchling,
   lxml,
   nix-update-script,
-  six,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "citeproc-py-styles";
-  version = "0.1.6";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "inveniosoftware";
     repo = "citeproc-py-styles";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l3oz6iQ6zQbX89FXnYJZcCKdLUSeXPHz3fTDBhcrzd0=";
+    hash = "sha256-4yIU/n/qKDGUVGAjPXY9fzqKnH0fByR6SOrJqmAhoeA=";
     fetchSubmodules = true;
   };
 
   build-system = [ hatchling ];
 
-  dependencies = [
-    lxml
-    six
-  ];
+  dependencies = [ lxml ];
 
   # Tests are additional requirements
   doCheck = false;
