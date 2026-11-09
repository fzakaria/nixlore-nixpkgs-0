From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.flask-admin: 2.2.0 -> 2.2.1
Date: Mon, 09 Nov 2026 02:36:13 +0000
Message-ID: <585232.patch.ffce92c252eb@nixpkgs.nixlore.dev>
In-Reply-To: <585232@nixpkgs.nixlore.dev>
References: <585232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585232/commits/ffce92c252eb5395a55c20d769fc310ce1016d13
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pallets-eco/flask-admin/compare/v2.2.0...v2.2.1

Changelog: https://github.com/pallets-eco/flask-admin/releases/tag/v2.2.1
---
 pkgs/development/python-modules/flask-admin/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-admin/default.nix b/pkgs/development/python-modules/flask-admin/default.nix
index fdc44414108b..ff78ed39121f 100644
--- a/pkgs/development/python-modules/flask-admin/default.nix
+++ b/pkgs/development/python-modules/flask-admin/default.nix
@@ -52,14 +52,14 @@
 
 buildPythonPackage rec {
   pname = "flask-admin";
-  version = "2.2.0";
+  version = "2.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pallets-eco";
     repo = "flask-admin";
     tag = "v${version}";
-    hash = "sha256-lRLyGvCat6nBixFKkrn4NxeVF52Hl32admAL37mf9wc=";
+    hash = "sha256-Bxcj/BwEMd/Qzhs9cI2sAPzmQ0Ge/Gw2LztS7IrSCA4=";
   };
 
   build-system = [ flit-core ];
@@ -130,6 +130,7 @@ buildPythonPackage rec {
     optional-dependencies.sqlalchemy-with-utils
     optional-dependencies.mongoengine
     optional-dependencies.peewee
+    optional-dependencies.azure-blob-storage
     optional-dependencies.images
     optional-dependencies.export
     optional-dependencies.translation
