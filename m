From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] sphinx-fortran: fix homepage
Date: Sun, 20 Sep 2026 03:09:02 +0000
Message-ID: <565116.patch.0dabc8f24be9@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/0dabc8f24be9b2c1736cd99ad680df4e833469f1
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-fortran/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinx-fortran/default.nix b/pkgs/development/python-modules/sphinx-fortran/default.nix
index 76e1f9f24e06..4d835b25630d 100644
--- a/pkgs/development/python-modules/sphinx-fortran/default.nix
+++ b/pkgs/development/python-modules/sphinx-fortran/default.nix
@@ -37,7 +37,7 @@ buildPythonPackage {
 
   meta = {
     description = "Fortran domain and autodoc extensions to Sphinx";
-    homepage = "http://sphinx-fortran.readthedocs.org/";
+    homepage = "http://sphinx-fortran.readthedocs.io/";
     license = lib.licenses.cecill21;
     maintainers = with lib.maintainers; [ loicreynier ];
   };
