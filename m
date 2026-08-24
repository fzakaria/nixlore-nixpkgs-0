From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphify: 0.9.42 -> 0.9.48
Date: Mon, 24 Aug 2026 09:50:15 +0000
Message-ID: <556014.patch.8c49a9bcb8e6@nixpkgs.nixlore.dev>
In-Reply-To: <556014@nixpkgs.nixlore.dev>
References: <556014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556014/commits/8c49a9bcb8e620c17237caa0b0f4f24c521a0181
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphify/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/graphify/package.nix b/pkgs/by-name/gr/graphify/package.nix
index 5cfe4c272b01..8e44e286cbf1 100644
--- a/pkgs/by-name/gr/graphify/package.nix
+++ b/pkgs/by-name/gr/graphify/package.nix
@@ -8,14 +8,14 @@
 python3Packages.buildPythonApplication rec {
   __structuredAttrs = true;
   pname = "graphify";
-  version = "0.9.42";
+  version = "0.9.48";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Graphify-Labs";
     repo = "graphify";
     tag = "v${version}";
-    hash = "sha256-QXdjA+xSgh6I+A2snvlaigHG2FQJWoFWIYQJfCmshGQ=";
+    hash = "sha256-gcQ8isXZQu/VQkK74vAaOKnbNdsxiez+TSZdRUxEMiA=";
   };
 
   build-system = [
@@ -77,6 +77,9 @@ python3Packages.buildPythonApplication rec {
     chinese = [
       jieba
     ];
+    commonlisp = [
+      tree-sitter-grammars.tree-sitter-commonlisp
+    ];
     leiden = [
       graspologic
     ];
