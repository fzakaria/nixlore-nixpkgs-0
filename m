From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pybind11: postInstallCheck -> postCheck
Date: Wed, 06 Aug 2025 19:48:52 +0000
Message-ID: <431558.patch.9378e3a8abbb@nixpkgs.nixlore.dev>
In-Reply-To: <431558@nixpkgs.nixlore.dev>
References: <431558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431558/commits/9378e3a8abbb66967824ecc198f446588d6edaf2
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de>
---
 pkgs/development/python-modules/pybind11/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
index 403e08f41e6c..2dfe5bfe805d 100644
--- a/pkgs/development/python-modules/pybind11/default.nix
+++ b/pkgs/development/python-modules/pybind11/default.nix
@@ -100,7 +100,7 @@ buildPythonPackage rec {
     "test_cross_module_exception_translator"
   ];
 
-  postInstallCheck = ''
+  postCheck = ''
     make cpptest
   '';
 
