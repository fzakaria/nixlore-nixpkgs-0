From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.colcon-cd: fix typo to re-enable pythonImportsCheck
Date: Fri, 26 Dec 2025 20:25:55 +0000
Message-ID: <474425.patch.183bbefb4c82@nixpkgs.nixlore.dev>
In-Reply-To: <474425@nixpkgs.nixlore.dev>
References: <474425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474425/commits/183bbefb4c8220d50111eb78605b38f89d6d1932
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colcon-cd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/colcon-cd/default.nix b/pkgs/development/python-modules/colcon-cd/default.nix
index ff66d6420806..c2acd60cb967 100644
--- a/pkgs/development/python-modules/colcon-cd/default.nix
+++ b/pkgs/development/python-modules/colcon-cd/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage rec {
     "test/test_spell_check.py"
   ];
 
-  pythonImportCheck = [ "colcon_cd" ];
+  pythonImportsCheck = [ "colcon_cd" ];
 
   meta = {
     description = "A shell function for colcon-core to change the current working directory.";
