From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pydantic-extra-types: 2.11.0 -> 2.11.1
Date: Tue, 04 Aug 2026 10:57:51 +0000
Message-ID: <549099.patch.9456a6407cd4@nixpkgs.nixlore.dev>
In-Reply-To: <549099@nixpkgs.nixlore.dev>
References: <549099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549099/commits/9456a6407cd4a02a7beaaf9c1311ddd1e00dd474
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pydantic/pydantic-extra-types/blob/v2.11.1/HISTORY.md
Validation: nix-build -A python3Packages.pydantic-extra-types (13471 passed, 37 deselected)
Reverse dependencies rebuilt: fastapi, litestar, uiprotect, mistral-common, npe2, pytenable
kfactory still fails on ruamel-yaml-string-0.1.1 lacking python3.14 support, unchanged from before
this bump.
---
 .../python-modules/pydantic-extra-types/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-extra-types/default.nix b/pkgs/development/python-modules/pydantic-extra-types/default.nix
index ea0f6d053597..68aada2b0e40 100644
--- a/pkgs/development/python-modules/pydantic-extra-types/default.nix
+++ b/pkgs/development/python-modules/pydantic-extra-types/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "pydantic-extra-types";
-  version = "2.11.0";
+  version = "2.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "pydantic-extra-types";
     tag = "v${version}";
-    hash = "sha256-aXhlfDBCpk8h3F4gXAQ40fVKxsoFvkmfO/roaqrGxho=";
+    hash = "sha256-4seg6MqCvKUgJj5BLAQE5sHUkz95hRA/0xBMLuoNO9k=";
   };
 
   build-system = [ hatchling ];
