From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/22] tree-sitter-grammars.tree-sitter-make: 0-unstable-2021-12-16 -> 0-unstable-2026-02-26
Date: Wed, 24 Jun 2026 18:23:25 +0000
Message-ID: <535038.patch.6138edfeb585@nixpkgs.nixlore.dev>
In-Reply-To: <535038@nixpkgs.nixlore.dev>
References: <535038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535038/commits/6138edfeb585cbbf50d943ab99e22a5eb4fc4f05
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrated to community-maintained tree-sitter-grammars organization.
---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index a5ed50d20dfd..360e11352a8a 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1575,10 +1575,10 @@
   };
 
   make = {
-    version = "0-unstable-2021-12-16";
-    url = "github:alemuller/tree-sitter-make";
-    rev = "a4b9187417d6be349ee5fd4b6e77b4172c6827dd";
-    hash = "sha256-qQqapnKKH5X8rkxbZG5PjnyxvnpyZHpFVi/CLkIn/x0=";
+    version = "0-unstable-2026-02-26";
+    url = "github:tree-sitter-grammars/tree-sitter-make";
+    rev = "70613f3d812cbabbd7f38d104d60a409c4008b43";
+    hash = "sha256-gyshhqVYiL0qSsMp38BM20FYc4uPgr2de5/DWsAJZGc=";
     meta = {
       license = lib.licenses.mit;
     };
