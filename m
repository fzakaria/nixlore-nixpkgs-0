From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pysigma-backend-sqlite: 2.1.1 -> 2.3.0
Date: Sat, 28 Nov 2026 08:43:05 +0000
Message-ID: <594503.patch.242c0c66b604@nixpkgs.nixlore.dev>
In-Reply-To: <594503@nixpkgs.nixlore.dev>
References: <594503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594503/commits/242c0c66b60492db3d8eac897ad8a34139b79392
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SigmaHQ/pySigma-backend-sqlite/compare/v2.1.1...v2.3.0

Changelog: https://github.com/SigmaHQ/pySigma-backend-sqlite/releases/tag/v2.3.0
---
 .../python-modules/pysigma-backend-sqlite/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma-backend-sqlite/default.nix b/pkgs/development/python-modules/pysigma-backend-sqlite/default.nix
index 51f95623e26f..93e7779bc15b 100644
--- a/pkgs/development/python-modules/pysigma-backend-sqlite/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-sqlite/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysigma-backend-sqlite";
-  version = "2.1.1";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SigmaHQ";
     repo = "pySigma-backend-sqlite";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oeZd1nla+wFz/GcXbCIxbHON0npYsPKyxjHXs0ztaP4=";
+    hash = "sha256-xTQwyrqGyDE3e6M3sBvrbn1Q6tNhq2cZ/iHoQ0pbWmE=";
   };
 
   pythonRelaxDeps = [ "pysigma" ];
