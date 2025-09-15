From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] python3Packages.xlsxwriter: 3.2.5 -> 3.2.9
Date: Mon, 15 Sep 2025 03:52:10 +0000
Message-ID: <443053.patch.b62d111d9da9@nixpkgs.nixlore.dev>
In-Reply-To: <443053@nixpkgs.nixlore.dev>
References: <443053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443053/commits/b62d111d9da9c479b06787abb5efd255873438a6
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://xlsxwriter.readthedocs.io/changes.html

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/xlsxwriter/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/xlsxwriter/default.nix b/pkgs/development/python-modules/xlsxwriter/default.nix
index 700a1bb6f93d..0f3bce1ce92b 100644
--- a/pkgs/development/python-modules/xlsxwriter/default.nix
+++ b/pkgs/development/python-modules/xlsxwriter/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "xlsxwriter";
-  version = "3.2.5";
+  version = "3.2.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jmcnamara";
     repo = "XlsxWriter";
-    rev = "RELEASE_${version}";
-    hash = "sha256-Z384IYFQzGViJXJQe+zovXn5X+MyOqGv0NKKlktcF4o=";
+    tag = "RELEASE_${version}";
+    hash = "sha256-nr7Qw24BzQo/qEpyM9687mUaebzzHv1FAPmsBVdMekg=";
   };
 
   build-system = [ setuptools ];
