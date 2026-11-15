From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.boschshcpy: 0.6.25 -> 0.6.27
Date: Sun, 15 Nov 2026 02:28:23 +0000
Message-ID: <588442.patch.07163acc6bd4@nixpkgs.nixlore.dev>
In-Reply-To: <588442@nixpkgs.nixlore.dev>
References: <588442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588442/commits/07163acc6bd4a215adcca1500c56b9fd50c8c4ab
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tschamm/boschshcpy/compare/v0.6.25...v0.6.27

Changelog: https://github.com/tschamm/boschshcpy/releases/tag/v0.6.27
---
 pkgs/development/python-modules/boschshcpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boschshcpy/default.nix b/pkgs/development/python-modules/boschshcpy/default.nix
index 717f0bde5dd8..9077ae1dfb50 100644
--- a/pkgs/development/python-modules/boschshcpy/default.nix
+++ b/pkgs/development/python-modules/boschshcpy/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boschshcpy";
-  version = "0.6.25";
+  version = "0.6.27";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tschamm";
     repo = "boschshcpy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-svr/+GTWOYW6sJxlTlkBN5meLyyuN0EG+Shqv+OucPk=";
+    hash = "sha256-cb9/dOYfn/ZU6jyPieD1QHkkS6J0vmqFP9xUC2LxIsI=";
   };
 
   build-system = [ setuptools ];
