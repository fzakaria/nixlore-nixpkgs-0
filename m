From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.neo4j: 6.3.0 -> 6.3.1
Date: Tue, 22 Sep 2026 09:06:17 +0000
Message-ID: <565789.patch.53f5bf3c55f4@nixpkgs.nixlore.dev>
In-Reply-To: <565789@nixpkgs.nixlore.dev>
References: <565789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565789/commits/53f5bf3c55f4add8ab20ecde09cc72c3b0a3e1ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/neo4j/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/neo4j/default.nix b/pkgs/development/python-modules/neo4j/default.nix
index a84bc90dcb50..7f4bc7bc1d87 100644
--- a/pkgs/development/python-modules/neo4j/default.nix
+++ b/pkgs/development/python-modules/neo4j/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "neo4j";
-  version = "6.3.0";
+  version = "6.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "neo4j";
     repo = "neo4j-python-driver";
     tag = finalAttrs.version;
-    hash = "sha256-9ehfq8CuhaSMmDz9o/2litchyg18CfXNpQRZpikLMXg=";
+    hash = "sha256-8dyOfTviZH5eibN1xwl662JxlshPtV9mAf74N3vWV70=";
   };
 
   postPatch = ''
