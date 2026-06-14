From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python3Packages.py-tes: 1.1.2 -> 1.1.4
Date: Sun, 14 Jun 2026 00:12:43 +0000
Message-ID: <531500.patch.612e2b10c4fb@nixpkgs.nixlore.dev>
In-Reply-To: <531500@nixpkgs.nixlore.dev>
References: <531500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531500/commits/612e2b10c4fbe91253f28e9ac2276835886bfc78
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ohsu-comp-bio/py-tes/releases/tag/1.1.4
---
 pkgs/development/python-modules/py-tes/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/py-tes/default.nix b/pkgs/development/python-modules/py-tes/default.nix
index 1e3a65834f29..c895df771e24 100644
--- a/pkgs/development/python-modules/py-tes/default.nix
+++ b/pkgs/development/python-modules/py-tes/default.nix
@@ -3,7 +3,6 @@
   attrs,
   buildPythonPackage,
   fetchFromGitHub,
-  future,
   python-dateutil,
   pytestCheckHook,
   requests,
@@ -14,21 +13,20 @@
 
 buildPythonPackage rec {
   pname = "py-tes";
-  version = "1.1.2";
+  version = "1.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ohsu-comp-bio";
     repo = "py-tes";
     tag = version;
-    hash = "sha256-hZF4koc/nZ8rBYKfhIQCLtn4DKiljJrSBgkKX8bMoQ0=";
+    hash = "sha256-/xgycSDFp17rPzC6ICf4e+vrIKWYPftDngx/u1/KHWk=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     attrs
-    future
     python-dateutil
     requests
     sphinx-rtd-theme
