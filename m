From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zammad: 7.1.2 -> 7.1.3
Date: Wed, 16 Sep 2026 05:35:23 +0000
Message-ID: <563776.patch.3f624e1881cb@nixpkgs.nixlore.dev>
In-Reply-To: <563776@nixpkgs.nixlore.dev>
References: <563776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563776/commits/3f624e1881cb1049a5de3dc645b5b6033b404e75
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zammad/zammad/compare/7.1.2...7.1.3

Changelog: https://zammad.com/en/product/releases/7-1-3
---
 pkgs/by-name/za/zammad/package.nix | 3 ++-
 pkgs/by-name/za/zammad/source.json | 4 ++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix
index 8813a7bfd8f8..ea0b7a9e5b06 100644
--- a/pkgs/by-name/za/zammad/package.nix
+++ b/pkgs/by-name/za/zammad/package.nix
@@ -23,7 +23,7 @@
 
 let
   pname = "zammad";
-  version = "7.1.2";
+  version = "7.1.3";
 
   src = applyPatches {
     src = fetchFromGitHub (lib.importJSON ./source.json);
@@ -134,6 +134,7 @@ stdenvNoCC.mkDerivation {
   };
 
   meta = {
+    changelog = "https://zammad.com/en/product/releases/${lib.replaceString "." "-" version}";
     description = "Web-based, open source user support/ticketing solution";
     homepage = "https://zammad.org";
     license = lib.licenses.agpl3Plus;
diff --git a/pkgs/by-name/za/zammad/source.json b/pkgs/by-name/za/zammad/source.json
index 6d25f7016c54..fcd74f601241 100644
--- a/pkgs/by-name/za/zammad/source.json
+++ b/pkgs/by-name/za/zammad/source.json
@@ -1,8 +1,8 @@
 {
   "owner": "zammad",
   "repo": "zammad",
-  "rev": "7195a4a3e3ba9e801b6ad93f191ae423ed573d15",
-  "hash": "sha256-DDDK08xWRPuq/kHQpDxaa6IECspqEYkqdXWofTGpB/U=",
+  "rev": "8facd9250f4e1634124965eb0ba79a78a3fcdc19",
+  "hash": "sha256-ElZ2lb+/56NV1vQIOQ0nq6+Wwbwi3BtMF1gPfPxe1fU=",
   "fetchSubmodules": true
 }
 
