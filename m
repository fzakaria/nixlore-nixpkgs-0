From: "Amaan Qureshi" <contact@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] tree-sitter-grammars.tree-sitter-yaml: switch to maintained fork
Date: Thu, 11 Sep 2025 17:07:52 +0000
Message-ID: <442100.patch.fb36ca605107@nixpkgs.nixlore.dev>
In-Reply-To: <442100@nixpkgs.nixlore.dev>
References: <442100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442100/commits/fb36ca605107c7f519b92bec6b0a13a393f158f0
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tree-sitter/grammars/tree-sitter-yaml.json    | 15 ++++++++-------
 .../tools/parsing/tree-sitter/update.nix          |  2 +-
 2 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-yaml.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-yaml.json
index 94b8ac0f1cf3..a0472d268303 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-yaml.json
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-yaml.json
@@ -1,13 +1,14 @@
 {
-  "url": "https://github.com/ikatyang/tree-sitter-yaml",
-  "rev": "0e36bed171768908f331ff7dff9d956bae016efb",
-  "date": "2021-05-11T12:47:24+08:00",
-  "path": "/nix/store/7d7m4zs4ydnwbn3xnfm3pvpy7gvkrmg8-tree-sitter-yaml",
-  "sha256": "0wyvjh62zdp5bhd2y8k7k7x4wz952l55i1c8d94rhffsbbf9763f",
-  "hash": "sha256-bpiT3FraOZhJaoiFWAoVJX1O+plnIi8aXOW2LwyU23M=",
+  "url": "https://github.com/tree-sitter-grammars/tree-sitter-yaml",
+  "rev": "9632edc32eb86966a482fcb3c9a7f4bb78ae0ddb",
+  "date": "2025-05-22T16:31:05+03:00",
+  "path": "/nix/store/rz2zq4cpjgkcnl9b3y0wckcz91a4b7lz-tree-sitter-yaml",
+  "sha256": "0j03miv56d0sh9cnnrxjxwzwjiypw9pqxpx698f9zjc80mlzyqk7",
+  "hash": "sha256-Z2L/aQWIyZ8cSqbfjm/i10fJP++yZ2tZgho0U3asA0g=",
   "fetchLFS": false,
   "fetchSubmodules": false,
   "deepClone": false,
   "fetchTags": false,
-  "leaveDotGit": false
+  "leaveDotGit": false,
+  "rootDir": ""
 }
diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index 2a499434aa6f..c9518d9f17a8 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -209,7 +209,7 @@ let
       repo = "tree-sitter-viml";
     };
     "tree-sitter-yaml" = {
-      orga = "ikatyang";
+      orga = "tree-sitter-grammars";
       repo = "tree-sitter-yaml";
     };
     "tree-sitter-zig" = {
