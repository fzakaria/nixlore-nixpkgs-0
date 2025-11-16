From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.griffe: 1.14.0 -> 1.15.0
Date: Sun, 16 Nov 2025 08:58:32 +0000
Message-ID: <462168.patch.696a73cfb7ab@nixpkgs.nixlore.dev>
In-Reply-To: <462168@nixpkgs.nixlore.dev>
References: <462168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462168/commits/696a73cfb7abb1b9f0ce5325a53d21cf684a7362
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mkdocstrings/griffe/blob/1.15.0/CHANGELOG.md
---
 pkgs/development/python-modules/griffe/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/griffe/default.nix b/pkgs/development/python-modules/griffe/default.nix
index bede5d9b0f33..f3167d44da1c 100644
--- a/pkgs/development/python-modules/griffe/default.nix
+++ b/pkgs/development/python-modules/griffe/default.nix
@@ -7,19 +7,20 @@
   git,
   jsonschema,
   pdm-backend,
+  pytest-gitconfig,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "griffe";
-  version = "1.14.0";
+  version = "1.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mkdocstrings";
     repo = "griffe";
     tag = version;
-    hash = "sha256-0koTrA1b3S1NO6w24S8eghWpYDkGEo61giRveQ7MZhM=";
+    hash = "sha256-AMMTAqsJfj2MltTgAxfvjUTVzi+ZFmx+J9pzhMp28Z4=";
   };
 
   build-system = [ pdm-backend ];
@@ -29,6 +30,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     git
     jsonschema
+    pytest-gitconfig
     pytestCheckHook
   ];
 
