From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.gto: 1.8.0 -> 1.9.0
Date: Thu, 09 Oct 2025 18:07:21 +0000
Message-ID: <450382.patch.4791de5d530a@nixpkgs.nixlore.dev>
In-Reply-To: <450382@nixpkgs.nixlore.dev>
References: <450382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450382/commits/4791de5d530ae38117bff71f0ca7069868ed77df
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/iterative/gto/releases/tag/1.9.0
---
 pkgs/development/python-modules/gto/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gto/default.nix b/pkgs/development/python-modules/gto/default.nix
index 0bb1848d491a..72ddf2639ed3 100644
--- a/pkgs/development/python-modules/gto/default.nix
+++ b/pkgs/development/python-modules/gto/default.nix
@@ -8,6 +8,7 @@
   funcy,
   gitMinimal,
   pydantic,
+  pydantic-settings,
   pytest-cov-stub,
   pytest-mock,
   pytest-test-utils,
@@ -25,7 +26,7 @@
 
 buildPythonPackage rec {
   pname = "gto";
-  version = "1.8.0";
+  version = "1.9.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -34,7 +35,7 @@ buildPythonPackage rec {
     owner = "iterative";
     repo = "gto";
     tag = version;
-    hash = "sha256-XgVV/WPs9QcxjVVsdvloo2+QWNViAJE404Nue7ZcBak=";
+    hash = "sha256-LXYpOnk9W/ellG70qZLihmvk4kvVcwZfE5buPNU2qzQ=";
   };
 
   build-system = [
@@ -46,6 +47,7 @@ buildPythonPackage rec {
     entrypoints
     funcy
     pydantic
+    pydantic-settings
     rich
     ruamel-yaml
     scmrepo
