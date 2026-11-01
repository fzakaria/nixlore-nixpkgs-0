From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pamqp: 4.0.1 -> 5.0.0
Date: Sun, 01 Nov 2026 23:36:00 +0000
Message-ID: <582002.patch.16ed3aca69c5@nixpkgs.nixlore.dev>
In-Reply-To: <582002@nixpkgs.nixlore.dev>
References: <582002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582002/commits/16ed3aca69c52b29ac03be8c7893d12ede353011
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gmr/pamqp/compare/4.0.1...5.0.0

Changelog: https://github.com/gmr/pamqp/blob/5.0.0/docs/changelog.md
---
 pkgs/development/python-modules/pamqp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pamqp/default.nix b/pkgs/development/python-modules/pamqp/default.nix
index ed8705297ce7..6df918003737 100644
--- a/pkgs/development/python-modules/pamqp/default.nix
+++ b/pkgs/development/python-modules/pamqp/default.nix
@@ -7,7 +7,7 @@
 }:
 
 buildPythonPackage (finalAttrs: {
-  version = "4.0.1";
+  version = "5.0.0";
   pname = "pamqp";
 
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
     owner = "gmr";
     repo = "pamqp";
     tag = finalAttrs.version;
-    hash = "sha256-WKkiwisCfGRkNbw8WtXqNe4OqUiRgVfVL7o0oMdeFJw=";
+    hash = "sha256-m/rzvDlk7j/SQ2XmXLj1nzSwP+LF3aeLHAUa9VtdgN8=";
   };
 
   build-system = [ hatchling ];
