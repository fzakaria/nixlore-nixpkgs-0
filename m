From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.eigenpy: 3.13.0 -> 3.14.0
Date: Fri, 04 Dec 2026 16:37:24 +0000
Message-ID: <597560.patch.3135ffcf9282@nixpkgs.nixlore.dev>
In-Reply-To: <597560@nixpkgs.nixlore.dev>
References: <597560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597560/commits/3135ffcf928204a659ace881b0fb4e55c66c8aa6
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/stack-of-tasks/eigenpy/compare/v3.13.0...v3.14.0

Changelog: https://github.com/stack-of-tasks/eigenpy/releases/tag/v3.14.0
---
 pkgs/development/python-modules/eigenpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/eigenpy/default.nix b/pkgs/development/python-modules/eigenpy/default.nix
index 181d89e03864..a020a0048afc 100644
--- a/pkgs/development/python-modules/eigenpy/default.nix
+++ b/pkgs/development/python-modules/eigenpy/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "eigenpy";
-  version = "3.13.0";
+  version = "3.14.0";
   pyproject = false; # Built with cmake
 
   src = fetchFromGitHub {
     owner = "stack-of-tasks";
     repo = "eigenpy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-05G0U1RjVwggfnABxZH+9kxDIo7M9rgxHCcTvNgTZCQ=";
+    hash = "sha256-fYQVXCn2hElsZFQXEm313IdK/CZ+ZCmuK+Gj5uHb1c8=";
   };
 
   outputs = [
