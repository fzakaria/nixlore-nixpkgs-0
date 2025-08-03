From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python312Packages.ciscoconfparse2: 0.8.17 -> 0.8.29
Date: Sun, 03 Aug 2025 06:34:27 +0000
Message-ID: <430542.patch.c61812a5df18@nixpkgs.nixlore.dev>
In-Reply-To: <430542@nixpkgs.nixlore.dev>
References: <430542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430542/commits/c61812a5df18e5df810fa5252e4ea3cd2b896aab
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mpenning/ciscoconfparse2/compare/refs/tags/0.8.17...refs/tags/0.8.29

Changelog: https://github.com/mpenning/ciscoconfparse2/blob/0.8.29/CHANGES.md
---
 pkgs/development/python-modules/ciscoconfparse2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ciscoconfparse2/default.nix b/pkgs/development/python-modules/ciscoconfparse2/default.nix
index 166eaba86ea4..3134599b8b40 100644
--- a/pkgs/development/python-modules/ciscoconfparse2/default.nix
+++ b/pkgs/development/python-modules/ciscoconfparse2/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "ciscoconfparse2";
-  version = "0.8.17";
+  version = "0.8.29";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mpenning";
     repo = "ciscoconfparse2";
     tag = version;
-    hash = "sha256-G6FR2v/FJE0ySpNXJ9603O16UjSqOkRB2+7xNoLBJAM=";
+    hash = "sha256-Dvryv3VPdyRuvIPksEnSlKnCJU70j2xd2aWpwXUGbUY=";
   };
 
   pythonRelaxDeps = [
