From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sqlit-tui: 1.6.1 -> 1.6.3
Date: Mon, 31 Aug 2026 21:10:34 +0000
Message-ID: <558550.patch.103a0d72cd1f@nixpkgs.nixlore.dev>
In-Reply-To: <558550@nixpkgs.nixlore.dev>
References: <558550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558550/commits/103a0d72cd1f4fe7fe8ee11d765b7dbefcbaab4c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Maxteabag/sqlit/compare/v1.6.1...v1.6.3

Changelog: https://github.com/Maxteabag/sqlit/releases/tag/v1.6.3
---
 pkgs/by-name/sq/sqlit-tui/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sq/sqlit-tui/package.nix b/pkgs/by-name/sq/sqlit-tui/package.nix
index 3554d659235e..25f5a5ee1ee6 100644
--- a/pkgs/by-name/sq/sqlit-tui/package.nix
+++ b/pkgs/by-name/sq/sqlit-tui/package.nix
@@ -8,7 +8,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "sqlit-tui";
-  version = "1.6.1";
+  version = "1.6.3";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "Maxteabag";
     repo = "sqlit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xKlL6Q32v7lD9RCwlkJidYmtwXqNiXLf9W57c7hxjFI=";
+    hash = "sha256-KV89xPmyTDL/VaViyPn9bosTQsnBER5AeGaiFWLU1Xc=";
   };
 
   build-system = with python3Packages; [
@@ -25,6 +25,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     setuptools-scm
   ];
 
+  pythonRelaxDeps = [
+    "textual-fastdatatable"
+  ];
   dependencies = with python3Packages; [
     docker
     duckdb
