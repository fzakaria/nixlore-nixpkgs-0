From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.xlsxwriter: 3.2.2 -> 3.2.5
Date: Fri, 15 Aug 2025 07:47:06 +0000
Message-ID: <433922.patch.af716bc553a7@nixpkgs.nixlore.dev>
In-Reply-To: <433922@nixpkgs.nixlore.dev>
References: <433922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433922/commits/af716bc553a71e22dd57e04463f74063505c4c9f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jmcnamara/XlsxWriter/compare/RELEASE_3.2.2...RELEASE_3.2.5

Changelog: https://xlsxwriter.readthedocs.io/changes.html
---
 pkgs/development/python-modules/xlsxwriter/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/xlsxwriter/default.nix b/pkgs/development/python-modules/xlsxwriter/default.nix
index 140d27601eee..7f504256c941 100644
--- a/pkgs/development/python-modules/xlsxwriter/default.nix
+++ b/pkgs/development/python-modules/xlsxwriter/default.nix
@@ -9,16 +9,16 @@
 
 buildPythonPackage rec {
   pname = "xlsxwriter";
-  version = "3.2.2";
+  version = "3.2.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "jmcnamara";
     repo = "XlsxWriter";
     rev = "RELEASE_${version}";
-    hash = "sha256-bacoOZckZVADMa81raUV9z3V1xj2Eid7B+gLb+MCccg=";
+    hash = "sha256-Z384IYFQzGViJXJQe+zovXn5X+MyOqGv0NKKlktcF4o=";
   };
 
   build-system = [ setuptools ];
