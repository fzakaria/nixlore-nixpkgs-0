From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.click-odoo-contrib: 1.23.1 -> 1.24
Date: Wed, 30 Sep 2026 22:14:07 +0000
Message-ID: <568799.patch.41601ea78368@nixpkgs.nixlore.dev>
In-Reply-To: <568799@nixpkgs.nixlore.dev>
References: <568799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568799/commits/41601ea78368ff39e10b2d8b4c8f4be1d18ac17a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/click-odoo-contrib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/click-odoo-contrib/default.nix b/pkgs/development/python-modules/click-odoo-contrib/default.nix
index eeae9cb6f47c..18215bfd04b8 100644
--- a/pkgs/development/python-modules/click-odoo-contrib/default.nix
+++ b/pkgs/development/python-modules/click-odoo-contrib/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "click-odoo-contrib";
-  version = "1.23.1";
+  version = "1.24";
   pyproject = true;
 
   src = fetchPypi {
     pname = "click_odoo_contrib";
     inherit version;
-    hash = "sha256-3xw3AstUtX99lT+rPOvBGSSqjAyxt752LibBMMbXSoU=";
+    hash = "sha256-fOBMQ8tLdawozwSp02g5NnAqKciu6TuTJrn4tFacX7s=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
