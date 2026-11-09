From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.restfly: 2.0.5 -> 2.0.6
Date: Mon, 09 Nov 2026 09:36:20 +0000
Message-ID: <585342.patch.2b31ed4b8a03@nixpkgs.nixlore.dev>
In-Reply-To: <585342@nixpkgs.nixlore.dev>
References: <585342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585342/commits/2b31ed4b8a03cb4f4a058eeafcb6968d97b49659
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/librestfly/restfly/blob/v2.0.6/CHANGELOG.md
---
 pkgs/development/python-modules/restfly/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/restfly/default.nix b/pkgs/development/python-modules/restfly/default.nix
index 3a3f5c44ba1c..4c9430819838 100644
--- a/pkgs/development/python-modules/restfly/default.nix
+++ b/pkgs/development/python-modules/restfly/default.nix
@@ -5,7 +5,6 @@
   httpx,
   pydantic-xml,
   pydantic,
-  pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-cov-stub,
   pytest-datafiles,
@@ -18,20 +17,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "restfly";
-  version = "2.0.5";
+  version = "2.0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stevemcgrath";
     repo = "restfly";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RE1k0orzDAqGSRfGaMrZ2gKXKVYt/lIYm+fn5HP3POA=";
+    hash = "sha256-gAHWVkURgdi4mfHJnr/qq7dlNXMt6+2WjbK73Kaag0c=";
   };
 
   build-system = [ setuptools ];
 
-  nativeBuildInputs = [ pyprojectVersionPatchHook ];
-
   dependencies = [
     httpx
     pydantic
