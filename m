From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.validate-pyproject-schema-store: 2026.12.02 -> 2026.12.09
Date: Fri, 11 Dec 2026 08:02:26 +0000
Message-ID: <600669.patch.18bda3928b96@nixpkgs.nixlore.dev>
In-Reply-To: <600669@nixpkgs.nixlore.dev>
References: <600669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600669/commits/18bda3928b9610c01d3ce8f94f09e594be861d05
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/henryiii/validate-pyproject-schema-store/compare/2026.12.02...2026.12.09

Changelog: https://github.com/henryiii/validate-pyproject-schema-store/releases/tag/2026.12.09
---
 .../validate-pyproject-schema-store/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
index 07659ff2e1aa..3954eb44f04a 100644
--- a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
+++ b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "validate-pyproject-schema-store";
-  version = "2026.12.02";
+  version = "2026.12.09";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "henryiii";
     repo = "validate-pyproject-schema-store";
     tag = finalAttrs.version;
-    hash = "sha256-K/5lD1EO3lGqdKleW7J1/dx+c0btl1lhhWcRf6VjNn8=";
+    hash = "sha256-yYJd24iEj0eo+6cy+XK4ZVtvJ9No1zMf3CG1j4fIWeA=";
   };
 
   build-system = [ hatchling ];
