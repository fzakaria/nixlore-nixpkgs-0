From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ida-hcli: 0.18.5 -> 0.21.0
Date: Sat, 05 Sep 2026 00:08:07 +0000
Message-ID: <560048.patch.8d034120f9a9@nixpkgs.nixlore.dev>
In-Reply-To: <560048@nixpkgs.nixlore.dev>
References: <560048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560048/commits/8d034120f9a91303bf656e62b2f3acb63803e74d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/HexRaysSA/ida-hcli/blob/refs/tags/v0.21.0/CHANGELOG.md
---
 pkgs/development/python-modules/ida-hcli/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ida-hcli/default.nix b/pkgs/development/python-modules/ida-hcli/default.nix
index a8ffdb60c9ec..fde793025e70 100644
--- a/pkgs/development/python-modules/ida-hcli/default.nix
+++ b/pkgs/development/python-modules/ida-hcli/default.nix
@@ -27,7 +27,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ida-hcli";
-  version = "0.18.5";
+  version = "0.21.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -36,7 +36,7 @@ buildPythonPackage (finalAttrs: {
     owner = "HexRaysSA";
     repo = "ida-hcli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-n8hLgVgxqaU7Au6HVgOEUKOm1LV3Wx/v42gi2gOD3Jk=";
+    hash = "sha256-GCR+DcZ3RZevfS2OO44LpkiQ7Fk1WtZpivLh2VONbHg=";
   };
 
   build-system = [ setuptools ];
@@ -73,7 +73,6 @@ buildPythonPackage (finalAttrs: {
     "tests/integration/"
     "tests/lib/test_ida_python.py"
     "tests/lib/test_ida.py"
-    "tests/lib/test_plugin_bundle_install.py"
     "tests/lib/test_plugin_collisions.py"
     "tests/lib/test_plugin_install.py"
     "tests/lib/test_plugin_records.py"
