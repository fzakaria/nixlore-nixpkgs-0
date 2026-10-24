From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.flask-admin: 2.2.1 -> 2.2.1-unstable-11-28
Date: Sat, 24 Oct 2026 18:33:55 +0000
Message-ID: <578423.patch.a3d236ed01b2@nixpkgs.nixlore.dev>
In-Reply-To: <578423@nixpkgs.nixlore.dev>
References: <578423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578423/commits/a3d236ed01b230f9f662536f418b232bc44fbce3
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

inclues PR https://github.com/pallets-eco/flask-admin/pull/3008
which fixes WTForms 3.3 and SQLAlchemy compatibility issues.

Unfortunately the commits cannot be applied cleanly to 2.2.1
version.

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/flask-admin/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/flask-admin/default.nix b/pkgs/development/python-modules/flask-admin/default.nix
index ff78ed39121f..eb824186e7dc 100644
--- a/pkgs/development/python-modules/flask-admin/default.nix
+++ b/pkgs/development/python-modules/flask-admin/default.nix
@@ -52,14 +52,14 @@
 
 buildPythonPackage rec {
   pname = "flask-admin";
-  version = "2.2.1";
+  version = "2.2.1-unstable-2026-11-28";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pallets-eco";
     repo = "flask-admin";
-    tag = "v${version}";
-    hash = "sha256-Bxcj/BwEMd/Qzhs9cI2sAPzmQ0Ge/Gw2LztS7IrSCA4=";
+    rev = "691752ba6700f5befbf77dc45137d3acd161352f";
+    hash = "sha256-r9CvKLlucZw7vdCNYceJueGsOCKwpWd5uEEjTm5+1ZM=";
   };
 
   build-system = [ flit-core ];
