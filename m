From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pycfmodel: 1.1.3 -> 1.2.0
Date: Thu, 25 Dec 2025 11:33:41 +0000
Message-ID: <474077.patch.dce1e3b6af7e@nixpkgs.nixlore.dev>
In-Reply-To: <474077@nixpkgs.nixlore.dev>
References: <474077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474077/commits/dce1e3b6af7ecb2bda0758bc660815e087c76ef3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Skyscanner/pycfmodel/compare/v1.1.3...v1.2.0

Changelog: https://github.com/Skyscanner/pycfmodel/releases/tag/v1.2.0
---
 pkgs/development/python-modules/pycfmodel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycfmodel/default.nix b/pkgs/development/python-modules/pycfmodel/default.nix
index e67e1fed2d39..f2b2e3bc6e65 100644
--- a/pkgs/development/python-modules/pycfmodel/default.nix
+++ b/pkgs/development/python-modules/pycfmodel/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "pycfmodel";
-  version = "1.1.3";
+  version = "1.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "Skyscanner";
     repo = "pycfmodel";
     tag = "v${version}";
-    hash = "sha256-ITgha0gZxGPCE+7HVQyDNiPI5uAYZo9Rz8fZVgCYgeM=";
+    hash = "sha256-ta6kS+MiSa2DZx18EQr7hvWYrK55j48hSBACtcklCpI=";
   };
 
   pythonRelaxDeps = [ "pydantic" ];
