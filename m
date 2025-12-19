From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alembic: 1.16.4 -> 1.17.2
Date: Fri, 19 Dec 2025 01:54:12 +0000
Message-ID: <472241.patch.be3b2d3cf300@nixpkgs.nixlore.dev>
In-Reply-To: <472241@nixpkgs.nixlore.dev>
References: <472241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472241/commits/be3b2d3cf30067a15ef7fa24c800f19792d4ae44
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://alembic.sqlalchemy.org/en/latest/changelog.html#changelog-1-17-2
Diff: https://github.com/sqlalchemy/alembic/compare/rel_1_16_4...rel_1_17_2
---
 pkgs/development/python-modules/alembic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alembic/default.nix b/pkgs/development/python-modules/alembic/default.nix
index 983c7e0dede4..35c72db050ed 100644
--- a/pkgs/development/python-modules/alembic/default.nix
+++ b/pkgs/development/python-modules/alembic/default.nix
@@ -20,12 +20,12 @@
 
 buildPythonPackage rec {
   pname = "alembic";
-  version = "1.16.4";
+  version = "1.17.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-76tq2g3Q+uLJIGCADgv1wdwmrxWhDgL7S6v/FktHJeI=";
+    hash = "sha256-u+l1FwXF4PFId/AtRsU9EIheN349kO2oEKAW+bqhno4=";
   };
 
   build-system = [ setuptools ];
