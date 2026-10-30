From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylookyloo: 1.41.2 -> 1.43.0
Date: Fri, 30 Oct 2026 09:07:02 +0000
Message-ID: <580884.patch.8e806004be0d@nixpkgs.nixlore.dev>
In-Reply-To: <580884@nixpkgs.nixlore.dev>
References: <580884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580884/commits/8e806004be0d12aad44adbd4b4271dbfe55c855c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Lookyloo/PyLookyloo/compare/v1.41.2...v1.43.0

Changelog: https://github.com/Lookyloo/PyLookyloo/releases/tag/v1.43.0
---
 pkgs/development/python-modules/pylookyloo/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pylookyloo/default.nix b/pkgs/development/python-modules/pylookyloo/default.nix
index 12cbff2877f3..1dd4e38f8133 100644
--- a/pkgs/development/python-modules/pylookyloo/default.nix
+++ b/pkgs/development/python-modules/pylookyloo/default.nix
@@ -5,27 +5,24 @@
   lookyloo-models,
   poetry-core,
   pydantic,
-  pyprojectVersionPatchHook,
   requests,
   urllib3,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pylookyloo";
-  version = "1.41.2";
+  version = "1.43.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Lookyloo";
     repo = "PyLookyloo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-37vABO+LWuvzHB6DiE68R24kLfVxyRYkmWmRE5ByYLk=";
+    hash = "sha256-lIFhS2o+8cTT6A93cVbmuW/WUe1YWdS0FuNzGv7i2FY=";
   };
 
   build-system = [ poetry-core ];
 
-  nativeBuildInputs = [ pyprojectVersionPatchHook ];
-
   dependencies = [
     lookyloo-models
     pydantic
