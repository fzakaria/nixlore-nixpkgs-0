From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] python3Packages.python-slugify: 8.0.4 -> 9.1.3
Date: Tue, 17 Nov 2026 09:42:45 +0000
Message-ID: <589427.patch.83dba084d576@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/83dba084d576752accec241c43669a0909541c04
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/un33k/python-slugify/blob/v9.1.3/CHANGELOG.md
---
 pkgs/development/python-modules/python-slugify/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-slugify/default.nix b/pkgs/development/python-modules/python-slugify/default.nix
index ebc6ccf96c6b..80bfafee3161 100644
--- a/pkgs/development/python-modules/python-slugify/default.nix
+++ b/pkgs/development/python-modules/python-slugify/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "python-slugify";
-  version = "8.0.4";
+  version = "9.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "un33k";
     repo = "python-slugify";
     tag = "v${version}";
-    hash = "sha256-zReUMIkItnDot3XyYCoPUNHrrAllbClWFYcxdTy3A30=";
+    hash = "sha256-bCOsExVFv+R4T6HQcJK3biyIHOXf5Ax8ZA9jQfno8v4=";
   };
 
   nativeBuildInputs = [ setuptools ];
@@ -30,8 +30,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  enabledTestPaths = [ "test.py" ];
-
   pythonImportsCheck = [ "slugify" ];
 
   meta = {
