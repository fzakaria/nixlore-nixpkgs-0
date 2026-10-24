From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.mcp: 2.2.0 -> 2.3.0
Date: Sat, 24 Oct 2026 21:04:49 +0000
Message-ID: <578499.patch.2d161e65d445@nixpkgs.nixlore.dev>
In-Reply-To: <578499@nixpkgs.nixlore.dev>
References: <578499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578499/commits/2d161e65d445671a70554f6f859c20cd6558fa91
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release changelog: https://github.com/modelcontextprotocol/python-sdk/releases/tag/v2.3.0
---
 pkgs/development/python-modules/mcp/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
index 75ae4998e1f1..c132dd7207a4 100644
--- a/pkgs/development/python-modules/mcp/default.nix
+++ b/pkgs/development/python-modules/mcp/default.nix
@@ -30,6 +30,7 @@
   rich,
 
   # tests
+  blockbuster,
   coverage,
   dirty-equals,
   griffelib,
@@ -47,7 +48,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mcp";
-  version = "2.2.0";
+  version = "2.3.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -55,7 +56,7 @@ buildPythonPackage (finalAttrs: {
     owner = "modelcontextprotocol";
     repo = "python-sdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nnpNXnQiFSGx5KQBDXHCOH0wE3cznlmI6s7vtchcj3A=";
+    hash = "sha256-CnXi78zYxm0/R4fON/DzRYMSDYM/XM/9SE3s+Cf1BR0=";
   };
 
   build-system = [
@@ -93,6 +94,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "mcp" ];
 
   nativeCheckInputs = [
+    blockbuster
     coverage
     dirty-equals
     griffelib
