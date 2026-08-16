From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] cwltool: 3.1.20260315121657 -> 3.2.20260720092025
Date: Sun, 16 Aug 2026 22:53:53 +0000
Message-ID: <553463.patch.e1209db53bc2@nixpkgs.nixlore.dev>
In-Reply-To: <553463@nixpkgs.nixlore.dev>
References: <553463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553463/commits/e1209db53bc23ce034babdadd11bb28f0e27a2ea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/common-workflow-language/cwltool/releases/tag/3.2.20260720092025
---
 pkgs/by-name/cw/cwltool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cw/cwltool/package.nix b/pkgs/by-name/cw/cwltool/package.nix
index 0c583225f398..e8fe0e113510 100644
--- a/pkgs/by-name/cw/cwltool/package.nix
+++ b/pkgs/by-name/cw/cwltool/package.nix
@@ -7,21 +7,21 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cwltool";
-  version = "3.1.20260315121657";
+  version = "3.2.20260720092025";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "common-workflow-language";
     repo = "cwltool";
     tag = finalAttrs.version;
-    hash = "sha256-0cd64fkaCMX+eaZ4maZW8sE+ZX7bTFy1DDY5leqf9B0=";
+    hash = "sha256-88u6DzBxfK4DvNUOZqIocm7Pf11QJJ9XnyUUTERYIBQ=";
   };
 
   postPatch = ''
     substituteInPlace setup.py \
       --replace-fail "PYTEST_RUNNER + " ""
     substituteInPlace pyproject.toml \
-      --replace-fail "mypy==1.19.1" "mypy"
+      --replace-fail "mypy==2.1.0" "mypy"
   '';
 
   pythonRelaxDeps = [
