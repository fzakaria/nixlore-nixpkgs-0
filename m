From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pydantic-yaml: remove importlib-metadata
Date: Fri, 15 Aug 2025 20:02:20 +0000
Message-ID: <434058.patch.3acc0ea4b9aa@nixpkgs.nixlore.dev>
In-Reply-To: <434058@nixpkgs.nixlore.dev>
References: <434058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434058/commits/3acc0ea4b9aa740bead5962a84dba82496dab592
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydantic-yaml/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-yaml/default.nix b/pkgs/development/python-modules/pydantic-yaml/default.nix
index 178a3313034b..de5f184ee66d 100644
--- a/pkgs/development/python-modules/pydantic-yaml/default.nix
+++ b/pkgs/development/python-modules/pydantic-yaml/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  importlib-metadata,
   pydantic,
   ruamel-yaml,
   typing-extensions,
@@ -32,7 +31,6 @@ buildPythonPackage rec {
   build-system = [ setuptools-scm ];
 
   dependencies = [
-    importlib-metadata
     pydantic
     ruamel-yaml
     typing-extensions
