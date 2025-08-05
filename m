From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-erlang: switch to maintained WhatsApp fork
Date: Tue, 05 Aug 2025 12:27:19 +0000
Message-ID: <431155.patch.c8ad640206cd@nixpkgs.nixlore.dev>
In-Reply-To: <431155@nixpkgs.nixlore.dev>
References: <431155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431155/commits/c8ad640206cd041bb5bf4d45de7522f10a325ffb
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

abstractmachineslab is archived and points to WhatsApp
---
 .../tree-sitter/grammars/tree-sitter-erlang.json     | 12 ++++++------
 .../development/tools/parsing/tree-sitter/update.nix |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-erlang.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-erlang.json
index 962b41354ba6..72ac83411a6e 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-erlang.json
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-erlang.json
@@ -1,10 +1,10 @@
 {
-  "url": "https://github.com/abstractmachineslab/tree-sitter-erlang",
-  "rev": "3a9c769444f08bbccce03845270efac0c641c5e7",
-  "date": "2022-10-20T12:35:01+02:00",
-  "path": "/nix/store/lcpjcmkb2js7mmvpd9w9c4gql0yqvdaj-tree-sitter-erlang",
-  "sha256": "10hv3brjvrvg81qxi956mrc16riknhaqmxb6vpl46k0zsm6cgj36",
-  "hash": "sha256-ZsjHTNUfTEPo3Wb1ihW0M2YTWK6mpNhxQG/nLfMaG4I=",
+  "url": "https://github.com/WhatsApp/tree-sitter-erlang",
+  "rev": "5dba13dcd531c19bf99829e2e0bb31f2e08e16fe",
+  "date": "2023-06-16T04:39:42-07:00",
+  "path": "/nix/store/m6f3qpkrcvj9ccmybq55ip3x33f3wkh5-tree-sitter-erlang",
+  "sha256": "123n9yb3g8fh27104n5bsmqpykv9wiqqj6hwn5cxx4rp9ls06zql",
+  "hash": "sha256-FH8DNE03k95ZsRwaiXHkaU9/cdWrWALCEdChN5ZPdog=",
   "fetchLFS": false,
   "fetchSubmodules": false,
   "deepClone": false,
diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index 2174fba4393f..ed448c56fb86 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -277,7 +277,7 @@ let
       repo = "tree-sitter-scss";
     };
     "tree-sitter-erlang" = {
-      orga = "abstractmachineslab";
+      orga = "WhatsApp";
       repo = "tree-sitter-erlang";
     };
     "tree-sitter-elixir" = {
