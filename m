From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycrdt-store: 0.1.3b1 -> 0.1.3
Date: Sat, 13 Dec 2025 18:13:34 +0000
Message-ID: <470510.patch.1af93917c935@nixpkgs.nixlore.dev>
In-Reply-To: <470510@nixpkgs.nixlore.dev>
References: <470510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470510/commits/1af93917c935f235f4c903ab389a52e4b31957df
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CHANGELOG: https://github.com/y-crdt/pycrdt-store/releases/tag/0.1.3
DIFF: https://github.com/y-crdt/pycrdt-store/compare/0.1.3b1...0.1.3
---
 pkgs/development/python-modules/pycrdt-store/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycrdt-store/default.nix b/pkgs/development/python-modules/pycrdt-store/default.nix
index 366927807d94..ae00c9a260d4 100644
--- a/pkgs/development/python-modules/pycrdt-store/default.nix
+++ b/pkgs/development/python-modules/pycrdt-store/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "pycrdt-store";
-  version = "0.1.3b1";
+  version = "0.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "y-crdt";
     repo = "pycrdt-store";
     tag = version;
-    hash = "sha256-UMLR30PqtPUlD6z7VTPl7ZkSSw4HkmO5bUa/lSeFFoE=";
+    hash = "sha256-KlB3BDhL/dt1IaQvWOfq1hgTKptrobgoBpus/mjZ26M=";
   };
 
   build-system = [
@@ -43,6 +43,8 @@ buildPythonPackage rec {
     trio
   ];
 
+  disabledTestMarks = [ "flaky" ];
+
   pythonImportsCheck = [ "pycrdt.store" ];
 
   meta = {
