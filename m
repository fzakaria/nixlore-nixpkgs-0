From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite-utils: 3.39 -> 4.0
Date: Tue, 07 Jul 2026 20:00:30 +0000
Message-ID: <539364.patch.f5c45f7f6334@nixpkgs.nixlore.dev>
In-Reply-To: <539364@nixpkgs.nixlore.dev>
References: <539364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539364/commits/f5c45f7f6334732ced98fb4e9935a5872a6d776d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlite-utils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlite-utils/default.nix b/pkgs/development/python-modules/sqlite-utils/default.nix
index acc78be8aea7..d6264b20d735 100644
--- a/pkgs/development/python-modules/sqlite-utils/default.nix
+++ b/pkgs/development/python-modules/sqlite-utils/default.nix
@@ -17,7 +17,7 @@
 }:
 buildPythonPackage rec {
   pname = "sqlite-utils";
-  version = "3.39";
+  version = "4.0";
   pyproject = true;
 
   build-system = [ setuptools ];
@@ -25,7 +25,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     inherit version;
     pname = "sqlite_utils";
-    hash = "sha256-v6Lqwps+PrXJZHKDeXUn/rz079Spu7Mdl5oUoR75280=";
+    hash = "sha256-zqcRgHwrvBiCntZCrhmiOoDoU/QTbE0qKAeKYRetlCY=";
   };
 
   dependencies = [
