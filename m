From: "bandithedoge" <bandithedoge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydantic-extra-types: 2.10.5 -> 2.11.0
Date: Sat, 27 Dec 2025 15:53:21 +0000
Message-ID: <474587.patch.07aca778df6e@nixpkgs.nixlore.dev>
In-Reply-To: <474587@nixpkgs.nixlore.dev>
References: <474587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474587/commits/07aca778df6e8a46b2adbcfe24d92805530e8cc8
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydantic-extra-types/default.nix        | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-extra-types/default.nix b/pkgs/development/python-modules/pydantic-extra-types/default.nix
index bd3f62e8f928..502102c06084 100644
--- a/pkgs/development/python-modules/pydantic-extra-types/default.nix
+++ b/pkgs/development/python-modules/pydantic-extra-types/default.nix
@@ -14,18 +14,19 @@
   python-ulid,
   pytz,
   pytestCheckHook,
+  cron-converter,
 }:
 
 buildPythonPackage rec {
   pname = "pydantic-extra-types";
-  version = "2.10.5";
+  version = "2.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "pydantic-extra-types";
     tag = "v${version}";
-    hash = "sha256-05yGIAgN/sW+Nj7F720ZAHeMz/AyvwHMfzp4OdLREe4=";
+    hash = "sha256-aXhlfDBCpk8h3F4gXAQ40fVKxsoFvkmfO/roaqrGxho=";
   };
 
   build-system = [ hatchling ];
@@ -44,12 +45,14 @@ buildPythonPackage rec {
       python-ulid
       pytz
       semver
+      cron-converter
     ];
     phonenumbers = [ phonenumbers ];
     pycountry = [ pycountry ];
     semver = [ semver ];
     python_ulid = [ python-ulid ];
     pendulum = [ pendulum ];
+    cron = [ cron-converter ];
   };
 
   pythonImportsCheck = [ "pydantic_extra_types" ];
