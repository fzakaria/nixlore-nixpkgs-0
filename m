From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.pysigma-backend-sqlite: 1.2.4 -> 2.1.1
Date: Fri, 20 Nov 2026 13:52:07 +0000
Message-ID: <590869.patch.d10db238cf8f@nixpkgs.nixlore.dev>
In-Reply-To: <590869@nixpkgs.nixlore.dev>
References: <590869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590869/commits/d10db238cf8f211ce8a9ac30482a5bc9f0bd0032
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SigmaHQ/pySigma-backend-sqlite/compare/v1.2.4...v2.1.1

Changelog: https://github.com/SigmaHQ/pySigma-backend-sqlite/releases/tag/v2.1.1
---
 .../python-modules/pysigma-backend-sqlite/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma-backend-sqlite/default.nix b/pkgs/development/python-modules/pysigma-backend-sqlite/default.nix
index f9eeaeacb50a..51f95623e26f 100644
--- a/pkgs/development/python-modules/pysigma-backend-sqlite/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-sqlite/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysigma-backend-sqlite";
-  version = "1.2.4";
+  version = "2.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SigmaHQ";
     repo = "pySigma-backend-sqlite";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EB2artjgZs236pqSvxefjWpU/DyP3OgRnqTLgF23eHE=";
+    hash = "sha256-oeZd1nla+wFz/GcXbCIxbHON0npYsPKyxjHXs0ztaP4=";
   };
 
   pythonRelaxDeps = [ "pysigma" ];
