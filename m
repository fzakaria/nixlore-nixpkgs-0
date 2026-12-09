From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.valetudo-map-parser: 0.3.6 -> 0.3.7
Date: Wed, 09 Dec 2026 14:34:54 +0000
Message-ID: <599861.patch.649fbdf9a582@nixpkgs.nixlore.dev>
In-Reply-To: <599861@nixpkgs.nixlore.dev>
References: <599861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599861/commits/649fbdf9a58297f9a281d9390f1bbc9d2b7db2a3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sca075/Python-package-valetudo-map-parser/compare/v0.3.6...v0.3.7

Changelog: https://github.com/sca075/Python-package-valetudo-map-parser/releases/tag/v0.3.7
---
 .../python-modules/valetudo-map-parser/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/valetudo-map-parser/default.nix b/pkgs/development/python-modules/valetudo-map-parser/default.nix
index d76ac96f74c7..cfcc4964f81a 100644
--- a/pkgs/development/python-modules/valetudo-map-parser/default.nix
+++ b/pkgs/development/python-modules/valetudo-map-parser/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "valetudo-map-parser";
-  version = "0.3.6";
+  version = "0.3.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sca075";
     repo = "Python-package-valetudo-map-parser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NZlWON+1H+sgYXQmzwj6q8P7O+04+GBah3BiNQk+ZD0=";
+    hash = "sha256-Y7d2wHdvysoVzGjdnF05dlhU936qC33XVSbQBJdWcRI=";
   };
 
   build-system = [ poetry-core ];
