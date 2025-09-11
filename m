From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] python3Packages.pybind11: postInstallCheck -> postCheck
Date: Thu, 11 Sep 2025 16:39:21 +0000
Message-ID: <442086.patch.dfa0194cacdb@nixpkgs.nixlore.dev>
In-Reply-To: <442086@nixpkgs.nixlore.dev>
References: <442086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442086/commits/dfa0194cacdbce7a1dc9df780a6a7144e02606a4
X-GitHub-Login: qweered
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
 
