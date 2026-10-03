From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/types: add doc-comment header for the manual
Date: Sat, 03 Oct 2026 14:10:45 +0000
Message-ID: <569842.patch.79564aed3e61@nixpkgs.nixlore.dev>
In-Reply-To: <569842@nixpkgs.nixlore.dev>
References: <569842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569842/commits/79564aed3e61cd7699788c970cdbd39fd869bc4d
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/function-catalog.json |  3 +--
 lib/types.nix             | 12 ++++++++++--
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/doc/function-catalog.json b/doc/function-catalog.json
index 7a896eeb20de..84c965da2334 100644
--- a/doc/function-catalog.json
+++ b/doc/function-catalog.json
@@ -37,8 +37,7 @@
       "description": "miscellaneous derivation-specific functions"
     },
     {
-      "id": "types",
-      "description": "module system types"
+      "id": "types"
     }
   ],
   "sources": [
diff --git a/lib/types.nix b/lib/types.nix
index c1797fab3e7c..8c5b12278211 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1,5 +1,13 @@
-# Definitions related to run-time type checking.  Used in particular
-# to type-check NixOS configurations.
+/**
+  Definitions related to run-time type checking.
+  Used to type-check NixOS configurations.
+
+  :::{.note}
+  Documentation for `lib.types` is currently being moved here.
+
+  See [all types](https://nixos.org/manual/nixos/stable/#sec-option-types)
+  :::
+*/
 { lib }:
 
 let
