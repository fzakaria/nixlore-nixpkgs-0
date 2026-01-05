From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-alembic: 3.1.1 -> 3.2.0
Date: Mon, 05 Jan 2026 21:43:05 +0000
Message-ID: <477288.patch.fc8bdeed7f4a@nixpkgs.nixlore.dev>
In-Reply-To: <477288@nixpkgs.nixlore.dev>
References: <477288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477288/commits/fc8bdeed7f4a1fe0a8a7ee76456566f83c456bd0
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/pallets-eco/flask-alembic/blob/3.2.0/CHANGES.md
- Diff: https://github.com/pallets-eco/flask-alembic/compare/3.1.1...3.2.0
---
 pkgs/development/python-modules/flask-alembic/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/flask-alembic/default.nix b/pkgs/development/python-modules/flask-alembic/default.nix
index b196c995f962..c8d17403074c 100644
--- a/pkgs/development/python-modules/flask-alembic/default.nix
+++ b/pkgs/development/python-modules/flask-alembic/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonAtLeast,
   flit-core,
   alembic,
   flask,
@@ -14,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "flask-alembic";
-  version = "3.1.1";
+  version = "3.2.0";
 
   pyproject = true;
 
@@ -22,7 +21,7 @@ buildPythonPackage rec {
     owner = "pallets-eco";
     repo = "flask-alembic";
     tag = version;
-    hash = "sha256-iHJr9l3w1WwZXDl573IV7+A7RDcawGL20sxxhAQQ628=";
+    hash = "sha256-g5xl5CEfSZUbZxCLYykjd94eVjxzBAkgoBcR4y7IYfM=";
   };
 
   build-system = [ flit-core ];
@@ -42,8 +41,6 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "flask_alembic" ];
 
   meta = {
-    # https://github.com/pallets-eco/flask-alembic/issues/47
-    broken = pythonAtLeast "3.13";
     homepage = "https://github.com/pallets-eco/flask-alembic";
     changelog = "https://github.com/pallets-eco/flask-alembic/blob/${src.tag}/CHANGES.md";
     license = lib.licenses.mit;
