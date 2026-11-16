From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.validate-pyproject-schema-store: 2026.11.13 -> 2026.11.14
Date: Mon, 16 Nov 2026 09:47:53 +0000
Message-ID: <588944.patch.3fca35399852@nixpkgs.nixlore.dev>
In-Reply-To: <588944@nixpkgs.nixlore.dev>
References: <588944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588944/commits/3fca3539985238bc73f6749472cab3e6bc0a1090
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/henryiii/validate-pyproject-schema-store/compare/2026.11.13...2026.11.14

Changelog: https://github.com/henryiii/validate-pyproject-schema-store/releases/tag/2026.11.14
---
 .../validate-pyproject-schema-store/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
index 32e98c272b94..dfa32eb173c2 100644
--- a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
+++ b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "validate-pyproject-schema-store";
-  version = "2026.11.13";
+  version = "2026.11.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "henryiii";
     repo = "validate-pyproject-schema-store";
     tag = finalAttrs.version;
-    hash = "sha256-CjYkckGk/Y9t4VihMGJtCEdhJm+ox5+2YEp8m5nAGs8=";
+    hash = "sha256-oXquqBrG88tF9W9RU20VbD1GkvOw1KFkPFt3xHy8TTI=";
   };
 
   build-system = [ hatchling ];
