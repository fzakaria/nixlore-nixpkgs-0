From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lacuscore: 1.26.1 -> 1.28.2
Date: Thu, 05 Nov 2026 00:55:55 +0000
Message-ID: <583409.patch.a04043ddcbe9@nixpkgs.nixlore.dev>
In-Reply-To: <583409@nixpkgs.nixlore.dev>
References: <583409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583409/commits/a04043ddcbe96cd968912338bcca64a8cf81cefd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ail-project/LacusCore/compare/v1.26.1...v1.28.2

Changelog: https://github.com/ail-project/LacusCore/releases/tag/v1.28.2
---
 pkgs/development/python-modules/lacuscore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lacuscore/default.nix b/pkgs/development/python-modules/lacuscore/default.nix
index 63fd499d61fc..670fba1973c4 100644
--- a/pkgs/development/python-modules/lacuscore/default.nix
+++ b/pkgs/development/python-modules/lacuscore/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lacuscore";
-  version = "1.26.1";
+  version = "1.28.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ail-project";
     repo = "LacusCore";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OHnpE1670A/J/FmtuVnLTdDaNU9nfZPaPlyguFT4UiM=";
+    hash = "sha256-yTo44GknpBNQgnAMwYeoX2B14IBKh3vw/IglhIRcV1A=";
   };
 
   pythonRelaxDeps = [
