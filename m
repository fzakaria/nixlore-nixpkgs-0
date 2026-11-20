From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.shiny: 1.7.0 -> 1.9.0
Date: Fri, 20 Nov 2026 13:37:57 +0000
Message-ID: <590863.patch.8d759baf2934@nixpkgs.nixlore.dev>
In-Reply-To: <590863@nixpkgs.nixlore.dev>
References: <590863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590863/commits/8d759baf2934b94cec8fe081840d115adbed952d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/posit-dev/py-shiny/compare/v1.7.0...v1.9.0

Changelog: https://github.com/posit-dev/py-shiny/blob/v1.9.0/CHANGELOG.md
---
 pkgs/development/python-modules/shiny/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shiny/default.nix b/pkgs/development/python-modules/shiny/default.nix
index 7fbb4164db45..e31c1b588c2b 100644
--- a/pkgs/development/python-modules/shiny/default.nix
+++ b/pkgs/development/python-modules/shiny/default.nix
@@ -49,14 +49,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "shiny";
-  version = "1.7.0";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "posit-dev";
     repo = "py-shiny";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4DnWfJS3vb2AASXyhLBcYhBh4LjLihTEIylm2ChWNtk=";
+    hash = "sha256-KhjMAfpvkEmgOEiW8fL+zPLKC5LXYtZ0bA7eK89dFlc=";
   };
 
   build-system = [
