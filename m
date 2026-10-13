From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-alembic: 3.2.0 -> 3.3.0
Date: Tue, 13 Oct 2026 05:33:04 +0000
Message-ID: <573493.patch.4786d9c01ff1@nixpkgs.nixlore.dev>
In-Reply-To: <573493@nixpkgs.nixlore.dev>
References: <573493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573493/commits/4786d9c01ff1f78c9827af14b49ab819b2748482
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-alembic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-alembic/default.nix b/pkgs/development/python-modules/flask-alembic/default.nix
index c8d17403074c..66ce5912f248 100644
--- a/pkgs/development/python-modules/flask-alembic/default.nix
+++ b/pkgs/development/python-modules/flask-alembic/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "flask-alembic";
-  version = "3.2.0";
+  version = "3.3.0";
 
   pyproject = true;
 
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "pallets-eco";
     repo = "flask-alembic";
     tag = version;
-    hash = "sha256-g5xl5CEfSZUbZxCLYykjd94eVjxzBAkgoBcR4y7IYfM=";
+    hash = "sha256-ljhIUfdkouheKqRW6SCuqiUBN6cGdVrcpaaeRBOUJQk=";
   };
 
   build-system = [ flit-core ];
