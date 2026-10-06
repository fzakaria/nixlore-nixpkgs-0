From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.neo4j: 6.3.1 -> 6.4.0
Date: Tue, 06 Oct 2026 21:53:06 +0000
Message-ID: <571078.patch.382f66ccf589@nixpkgs.nixlore.dev>
In-Reply-To: <571078@nixpkgs.nixlore.dev>
References: <571078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571078/commits/382f66ccf589406b5925beb42067db588a4beb1f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/neo4j/neo4j-python-driver/compare/6.3.1...6.4.0

Changelog: https://github.com/neo4j/neo4j-python-driver/releases/tag/6.4.0
---
 pkgs/development/python-modules/neo4j/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/neo4j/default.nix b/pkgs/development/python-modules/neo4j/default.nix
index 7f4bc7bc1d87..a303b3ce9ee3 100644
--- a/pkgs/development/python-modules/neo4j/default.nix
+++ b/pkgs/development/python-modules/neo4j/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "neo4j";
-  version = "6.3.1";
+  version = "6.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "neo4j";
     repo = "neo4j-python-driver";
     tag = finalAttrs.version;
-    hash = "sha256-8dyOfTviZH5eibN1xwl662JxlshPtV9mAf74N3vWV70=";
+    hash = "sha256-5K0TZGEWEuojbq+4TJiRHltg1gyFH8qsP6RexdvLlws=";
   };
 
   postPatch = ''
