From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] python3Packages.drf-spectacular: update test setup
Date: Sat, 08 Aug 2026 22:40:13 +0000
Message-ID: <550626.patch.5a39c8bdf1cd@nixpkgs.nixlore.dev>
In-Reply-To: <550626@nixpkgs.nixlore.dev>
References: <550626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550626/commits/5a39c8bdf1cdafb311c18218a84fa6de31191fe8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/drf-spectacular/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/drf-spectacular/default.nix b/pkgs/development/python-modules/drf-spectacular/default.nix
index 3afbf1cc7263..b9378cf2fc69 100644
--- a/pkgs/development/python-modules/drf-spectacular/default.nix
+++ b/pkgs/development/python-modules/drf-spectacular/default.nix
@@ -8,6 +8,7 @@
   django-oauth-toolkit,
   django-polymorphic,
   django-rest-auth,
+  django-rest-knox,
   django-rest-polymorphic,
   djangorestframework,
   djangorestframework-camel-case,
@@ -60,6 +61,7 @@ buildPythonPackage rec {
     django-oauth-toolkit
     django-polymorphic
     django-rest-auth
+    django-rest-knox
     django-rest-polymorphic
     djangorestframework-camel-case
     djangorestframework-dataclasses
@@ -77,8 +79,6 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # django-oauth-toolkit 3.4.1 added a new error that the example application has
     "tests/test_command.py::test_command_check"
-    # django-rest-knox is not packaged
-    "tests/contrib/test_knox_auth_token.py"
     # Outdated test artifact
     "tests/contrib/test_pydantic.py"
     # Test requires django with gdal
