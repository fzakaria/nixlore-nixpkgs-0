From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.cloudsplaining: remove disabled
Date: Thu, 25 Dec 2025 11:33:54 +0000
Message-ID: <474078.patch.6cb17fdcb2d9@nixpkgs.nixlore.dev>
In-Reply-To: <474078@nixpkgs.nixlore.dev>
References: <474078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474078/commits/6cb17fdcb2d90f9c88039b037260274d17911f8c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cloudsplaining/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/cloudsplaining/default.nix b/pkgs/development/python-modules/cloudsplaining/default.nix
index ca89646dfa00..f891984e6085 100644
--- a/pkgs/development/python-modules/cloudsplaining/default.nix
+++ b/pkgs/development/python-modules/cloudsplaining/default.nix
@@ -11,7 +11,6 @@
   markdown,
   policy-sentry,
   pytestCheckHook,
-  pythonOlder,
   pyyaml,
   schema,
   setuptools,
@@ -22,8 +21,6 @@ buildPythonPackage rec {
   version = "0.8.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "salesforce";
     repo = "cloudsplaining";
