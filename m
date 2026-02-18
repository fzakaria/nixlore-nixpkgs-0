From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.sqlmodel: 0.0.34 -> 0.0.37
Date: Wed, 18 Feb 2026 09:49:56 +0000
Message-ID: <491710.patch.d37707e7ab4f@nixpkgs.nixlore.dev>
In-Reply-To: <491710@nixpkgs.nixlore.dev>
References: <491710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491710/commits/d37707e7ab4f18c3ae75d13977158c50fddc907a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tiangolo/sqlmodel/compare/0.0.34...0.0.37

Changelog: https://github.com/fastapi/sqlmodel/releases/tag/0.0.37
---
 pkgs/development/python-modules/sqlmodel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlmodel/default.nix b/pkgs/development/python-modules/sqlmodel/default.nix
index c44436d195a5..e71fe153fa52 100644
--- a/pkgs/development/python-modules/sqlmodel/default.nix
+++ b/pkgs/development/python-modules/sqlmodel/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sqlmodel";
-  version = "0.0.34";
+  version = "0.0.37";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tiangolo";
     repo = "sqlmodel";
     tag = finalAttrs.version;
-    hash = "sha256-qcRWtp4f2ce4oHUN1IHL3v+aumTMc5aEaWn23Kt2rZM=";
+    hash = "sha256-Ir0bWLdWF1h9Hr83QAbn5GiA9dh06Zrinltv54IKaM0=";
   };
 
   build-system = [ pdm-backend ];
