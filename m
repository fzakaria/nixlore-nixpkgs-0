From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] python3Packages.pydantic-extra-types: 2.11.0 -> 2.11.2
Date: Tue, 17 Nov 2026 09:42:56 +0000
Message-ID: <589427.patch.5e917ca884c8@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/5e917ca884c8599fb20dcc225176809c67e95ba5
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pydantic/pydantic-extra-types/blob/v2.11.2/HISTORY.md
---
 .../python-modules/pydantic-extra-types/default.nix         | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-extra-types/default.nix b/pkgs/development/python-modules/pydantic-extra-types/default.nix
index ea0f6d053597..437fee0f2fd3 100644
--- a/pkgs/development/python-modules/pydantic-extra-types/default.nix
+++ b/pkgs/development/python-modules/pydantic-extra-types/default.nix
@@ -7,6 +7,7 @@
   pydantic,
   typing-extensions,
   cron-converter,
+  jsonschema,
   semver,
   pendulum,
   phonenumbers,
@@ -20,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "pydantic-extra-types";
-  version = "2.11.0";
+  version = "2.11.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "pydantic-extra-types";
     tag = "v${version}";
-    hash = "sha256-aXhlfDBCpk8h3F4gXAQ40fVKxsoFvkmfO/roaqrGxho=";
+    hash = "sha256-O8pw9oX+7hthg4/WtPAQXFwXT6qqan0xRGlE2Er7gtk=";
   };
 
   build-system = [ hatchling ];
@@ -40,6 +41,7 @@ buildPythonPackage rec {
   optional-dependencies = {
     all = [
       cron-converter
+      jsonschema
       pendulum
       phonenumbers
       pycountry
