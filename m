From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/93] python3Packages.fumis: 0.4.0 -> 0.4.1
Date: Wed, 02 Sep 2026 20:39:32 +0000
Message-ID: <559280.patch.c475ad2107fb@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/c475ad2107fb6e843f489f684d10ba48224d3b74
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/frenck/python-fumis/compare/v0.4.0...v0.4.1

Changelog: https://github.com/frenck/python-fumis/releases/tag/v0.4.1
---
 pkgs/development/python-modules/fumis/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/fumis/default.nix b/pkgs/development/python-modules/fumis/default.nix
index 0e1d9c605786..df2b4cee5919 100644
--- a/pkgs/development/python-modules/fumis/default.nix
+++ b/pkgs/development/python-modules/fumis/default.nix
@@ -12,7 +12,7 @@
   pytest-cov-stub,
   pytestCheckHook,
   rich,
-  syrupy,
+  syrupy_6,
   textual,
   textual-plotext,
   typer,
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fumis";
-  version = "0.4.0";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "frenck";
     repo = "python-fumis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yh1gxQ8iqHIE/pavzjYUXdaHnnHD0Ae6Yd/Elc/ZNmY=";
+    hash = "sha256-xW7X6SLVFH8nCRUmABp0Rk+UWM15ODknGsCkCtMYOGs=";
   };
 
   postPatch = ''
@@ -60,7 +60,7 @@ buildPythonPackage (finalAttrs: {
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
-    syrupy
+    syrupy_6
   ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
