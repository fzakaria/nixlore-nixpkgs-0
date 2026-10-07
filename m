From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.validate-pyproject: 0.25 -> 0.26
Date: Wed, 07 Oct 2026 05:59:38 +0000
Message-ID: <571191.patch.afd01ea783d4@nixpkgs.nixlore.dev>
In-Reply-To: <571191@nixpkgs.nixlore.dev>
References: <571191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571191/commits/afd01ea783d4ff6476358f0b0239d09abb4a321e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/abravalheri/validate-pyproject/compare/0.25...0.26

Changelog: https://github.com/abravalheri/validate-pyproject/blob/refs/tags/0.26/CHANGELOG.rst
---
 .../python-modules/validate-pyproject/default.nix           | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/validate-pyproject/default.nix b/pkgs/development/python-modules/validate-pyproject/default.nix
index a5974a508db5..10047678e0b0 100644
--- a/pkgs/development/python-modules/validate-pyproject/default.nix
+++ b/pkgs/development/python-modules/validate-pyproject/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "validate-pyproject";
-  version = "0.25";
+  version = "0.26";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -24,8 +24,8 @@ buildPythonPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "abravalheri";
     repo = "validate-pyproject";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-byxghU2x8at4tAAOzIzlnnsMbvzer//0R0DNiIE4Dpk=";
+    tag = finalAttrs.version;
+    hash = "sha256-D56oopd55qV1yMarAXQ7OWXau+zevGdCBsOQt8fGFBU=";
   };
 
   build-system = [
