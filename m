From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.neo4j: 6.4.0 -> 6.4.1
Date: Fri, 16 Oct 2026 20:51:17 +0000
Message-ID: <574980.patch.c41874d45d70@nixpkgs.nixlore.dev>
In-Reply-To: <574980@nixpkgs.nixlore.dev>
References: <574980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574980/commits/c41874d45d704e87dcf671616dc822bf0d9db562
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/neo4j/neo4j-python-driver/compare/6.4.0...6.4.1

Changelog: https://github.com/neo4j/neo4j-python-driver/releases/tag/6.4.1
---
 pkgs/development/python-modules/neo4j/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/neo4j/default.nix b/pkgs/development/python-modules/neo4j/default.nix
index a303b3ce9ee3..3208c67fde8d 100644
--- a/pkgs/development/python-modules/neo4j/default.nix
+++ b/pkgs/development/python-modules/neo4j/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "neo4j";
-  version = "6.4.0";
+  version = "6.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "neo4j";
     repo = "neo4j-python-driver";
     tag = finalAttrs.version;
-    hash = "sha256-5K0TZGEWEuojbq+4TJiRHltg1gyFH8qsP6RexdvLlws=";
+    hash = "sha256-7WlNJAsTKlAbkEnsCvJb4PvOJzNJR3CP5DVJpCKMsSo=";
   };
 
   postPatch = ''
