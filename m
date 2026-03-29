From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammar.tree-sitter-just: 0-unstable-2026-03-15 -> 0.2.0
Date: Sun, 29 Mar 2026 00:27:43 +0000
Message-ID: <504549.patch.9289207b5a63@nixpkgs.nixlore.dev>
In-Reply-To: <504549@nixpkgs.nixlore.dev>
References: <504549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504549/commits/9289207b5a63fe0ecb2bbae7cf67a4abcd10b1b0
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is now tagging releases, so we can move away from unstable
versions. The only change in this new release is to update all the metadata
to point to the new repo.
---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 882525f8aa03..35302782c41a 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -1329,10 +1329,10 @@
   };
 
   just = {
-    version = "0-unstable-2026-03-15";
+    version = "0.2.0";
     url = "github:casey/tree-sitter-just";
-    rev = "d9da862c156020c1a83d3c6ccdda32be6d8a5d4a";
-    hash = "sha256-YV+vab/QqGHVPV1e3wjd0w1nFskJEIU4ukq/yIlojk0=";
+    rev = "5685543a6e64f66335e25518c9ae8ffa1dae3d01";
+    hash = "sha256-lrW5E+HIqrDSWZ4+KOjIc80/wYm/WV9ZOfdLXxPIbX4=";
     meta = {
       license = lib.licenses.asl20;
       maintainers = with lib.maintainers; [
