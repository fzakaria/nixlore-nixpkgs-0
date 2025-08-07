From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.lacuscore: 1.14.0 -> 1.14.1
Date: Thu, 07 Aug 2025 22:40:49 +0000
Message-ID: <431867.patch.d90c735ac4b1@nixpkgs.nixlore.dev>
In-Reply-To: <431867@nixpkgs.nixlore.dev>
References: <431867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431867/commits/d90c735ac4b1c639fa2c9cff3df94aa69ea75ad9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ail-project/LacusCore/compare/refs/tags/v1.14.0...refs/tags/v1.14.1

Changelog: https://github.com/ail-project/LacusCore/releases/tag/v1.14.1
---
 pkgs/development/python-modules/lacuscore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lacuscore/default.nix b/pkgs/development/python-modules/lacuscore/default.nix
index 573090fad011..4e85e74aae25 100644
--- a/pkgs/development/python-modules/lacuscore/default.nix
+++ b/pkgs/development/python-modules/lacuscore/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "lacuscore";
-  version = "1.14.0";
+  version = "1.14.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "ail-project";
     repo = "LacusCore";
     tag = "v${version}";
-    hash = "sha256-szcvg4jfJ84kHYWjPBwecfvfsc258SS0OIuYle1lC1g=";
+    hash = "sha256-5wNdYvfq20pkYpNafYR3Neai/kofweZtUmbdGCd15c0=";
   };
 
   pythonRelaxDeps = [
