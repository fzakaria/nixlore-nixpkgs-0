From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sqlalchemy-cockroachdb: 2.0.3 -> 2.0.4
Date: Sat, 25 Apr 2026 10:46:26 +0000
Message-ID: <513334.patch.01ffd2aa2ad2@nixpkgs.nixlore.dev>
In-Reply-To: <513334@nixpkgs.nixlore.dev>
References: <513334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513334/commits/01ffd2aa2ad20d08839cfa209b3dc7905b4eb3b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sqlalchemy-cockroachdb/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlalchemy-cockroachdb/default.nix b/pkgs/development/python-modules/sqlalchemy-cockroachdb/default.nix
index b391790f4062..a9ff501b7228 100644
--- a/pkgs/development/python-modules/sqlalchemy-cockroachdb/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-cockroachdb/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "sqlalchemy-cockroachdb";
-  version = "2.0.3";
+  version = "2.0.4";
   pyproject = true;
 
   src = fetchPypi {
     pname = "sqlalchemy_cockroachdb";
     inherit version;
-    hash = "sha256-SLdj/9iypNydVkWZNKVtfV/61BXG5o0RS67l0Sz3nB0=";
+    hash = "sha256-9mNU0rk9qJy0UkxbeKRNDPWolD0yi38K7kqh38YXi2U=";
   };
 
   build-system = [
