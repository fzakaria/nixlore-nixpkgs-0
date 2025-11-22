From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-sqlalchemy-lite: 0.2.0 -> 0.2.1
Date: Sat, 22 Nov 2025 01:46:26 +0000
Message-ID: <463902.patch.86405da0fc87@nixpkgs.nixlore.dev>
In-Reply-To: <463902@nixpkgs.nixlore.dev>
References: <463902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463902/commits/86405da0fc87822de3f99dd0b8ace7bd4ff0589d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pallets-eco/flask-sqlalchemy-lite/compare/0.2.0...0.2.1

Changelog: https://github.com/pallets-eco/flask-sqlalchemy-lite/blob/0.2.1/CHANGES.md
---
 .../python-modules/flask-sqlalchemy-lite/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-sqlalchemy-lite/default.nix b/pkgs/development/python-modules/flask-sqlalchemy-lite/default.nix
index df55e53a65b6..fb1ae3e73aac 100644
--- a/pkgs/development/python-modules/flask-sqlalchemy-lite/default.nix
+++ b/pkgs/development/python-modules/flask-sqlalchemy-lite/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "flask-sqlalchemy-lite";
-  version = "0.2.0";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pallets-eco";
     repo = "flask-sqlalchemy-lite";
     tag = version;
-    hash = "sha256-c7lTxihlW48bj9+pU2uq2V/dQrZCi5kq2gWdFhipQGE=";
+    hash = "sha256-KX4kpqgvNlcAe4NSWaSkcgtPQINmeQOx46/4uFM8q8A=";
   };
 
   build-system = [ flit-core ];
