From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pyiskra: 0.1.26 -> 0.1.27
Date: Thu, 11 Sep 2025 21:06:33 +0000
Message-ID: <442189.patch.f54a1b5e7f4f@nixpkgs.nixlore.dev>
In-Reply-To: <442189@nixpkgs.nixlore.dev>
References: <442189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442189/commits/f54a1b5e7f4fa24cf2ae94e63b6f5f397b0a7b1c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Iskramis/pyiskra/compare/v0.1.26...v0.1.27

Changelog: https://github.com/Iskramis/pyiskra/releases/tag/v0.1.27
---
 pkgs/development/python-modules/pyiskra/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyiskra/default.nix b/pkgs/development/python-modules/pyiskra/default.nix
index 2d2126f8076a..1cac801430c7 100644
--- a/pkgs/development/python-modules/pyiskra/default.nix
+++ b/pkgs/development/python-modules/pyiskra/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pyiskra";
-  version = "0.1.26";
+  version = "0.1.27";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Iskramis";
     repo = "pyiskra";
     tag = "v${version}";
-    hash = "sha256-RUMMXlLdG4cqBrNOK5f1jv0jSU8n/P3XrvA7l1hij1g=";
+    hash = "sha256-qPyspRYXolndNMLHG2Ln6eL0emRCYYr/00WhrX876k0=";
   };
 
   build-system = [ setuptools ];
