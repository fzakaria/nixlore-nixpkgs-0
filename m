From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sqlmodel: 0.0.38 -> 0.0.39
Date: Fri, 26 Jun 2026 20:22:42 +0000
Message-ID: <535797.patch.b40e31b17d12@nixpkgs.nixlore.dev>
In-Reply-To: <535797@nixpkgs.nixlore.dev>
References: <535797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535797/commits/b40e31b17d12f7a545ede705164c1232196ef6fc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fastapi/sqlmodel/releases/tag/0.0.39
---
 pkgs/development/python-modules/sqlmodel/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlmodel/default.nix b/pkgs/development/python-modules/sqlmodel/default.nix
index 74b44d0945e8..2a5e8c0dfb14 100644
--- a/pkgs/development/python-modules/sqlmodel/default.nix
+++ b/pkgs/development/python-modules/sqlmodel/default.nix
@@ -10,18 +10,19 @@
   pydantic,
   pytestCheckHook,
   sqlalchemy,
+  typer,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "sqlmodel";
-  version = "0.0.38";
+  version = "0.0.39";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tiangolo";
     repo = "sqlmodel";
     tag = finalAttrs.version;
-    hash = "sha256-GjTqsZVvuTIYxzs7d0bFE6mKPQR4ZlZywGguzOVwHnk=";
+    hash = "sha256-KrKlg1ZiThxDHmrIwy+oEAAmwUn/u8n4FKGTu1iCh1A=";
   };
 
   build-system = [ pdm-backend ];
@@ -37,6 +38,7 @@ buildPythonPackage (finalAttrs: {
     dirty-equals
     fastapi
     pytestCheckHook
+    typer
   ];
 
   pythonImportsCheck = [ "sqlmodel" ];
