From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.easyenergy: 3.0.0 -> 3.0.1
Date: Thu, 14 May 2026 23:11:10 +0000
Message-ID: <520249.patch.ed5d3af0a8cb@nixpkgs.nixlore.dev>
In-Reply-To: <520249@nixpkgs.nixlore.dev>
References: <520249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520249/commits/ed5d3af0a8cbc4b1260255d52d0d63dba916a44f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/klaasnicolaas/python-easyenergy/compare/v3.0.0...v3.0.1

Changelog: https://github.com/klaasnicolaas/python-easyenergy/releases/tag/v3.0.1
---
 pkgs/development/python-modules/easyenergy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/easyenergy/default.nix b/pkgs/development/python-modules/easyenergy/default.nix
index d58b5b9b98b6..13e5c9134e36 100644
--- a/pkgs/development/python-modules/easyenergy/default.nix
+++ b/pkgs/development/python-modules/easyenergy/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "easyenergy";
-  version = "3.0.0";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "klaasnicolaas";
     repo = "python-easyenergy";
     tag = "v${version}";
-    hash = "sha256-aCRXL//hGJyG1eIonz/HJqFyG9eGKOoFhd6yD5zAR3s=";
+    hash = "sha256-GzsTAm5D0DVQ7OHfsCwn7Jdv1K1rEhz3KGuERRlTEmI=";
   };
 
   postPatch = ''
