From: "sarahec" <sarahec@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python312Packages.langgraph: 1.0.1 -> 1.0.3
Date: Sun, 23 Nov 2025 20:11:10 +0000
Message-ID: <464365.patch.2d7928d1b5b6@nixpkgs.nixlore.dev>
In-Reply-To: <464365@nixpkgs.nixlore.dev>
References: <464365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464365/commits/2d7928d1b5b6943e028e43c17515292df145c9de
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langgraph/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph/default.nix b/pkgs/development/python-modules/langgraph/default.nix
index 8c0ac5e6875a..8127b99ad4bd 100644
--- a/pkgs/development/python-modules/langgraph/default.nix
+++ b/pkgs/development/python-modules/langgraph/default.nix
@@ -40,14 +40,14 @@
 }:
 buildPythonPackage rec {
   pname = "langgraph";
-  version = "1.0.1";
+  version = "1.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     tag = version;
-    hash = "sha256-YjO8KfDx7lZOps+dG7CPsY7LOqhKIBdfCXexPsR2pB4=";
+    hash = "sha256-aLcozJi02L7jLbsiu87CqeeLiHZP2oqNdD6z2danCUA=";
   };
 
   postgresqlTestSetupPost = ''
