From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.flexparser: remove unused dependency pytest-mpl
Date: Fri, 26 Jun 2026 21:47:42 +0000
Message-ID: <535829.patch.83c50ab4ab53@nixpkgs.nixlore.dev>
In-Reply-To: <535829@nixpkgs.nixlore.dev>
References: <535829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535829/commits/83c50ab4ab53e7f5ca1947d489296a8d101c277a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flexparser/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/flexparser/default.nix b/pkgs/development/python-modules/flexparser/default.nix
index 51d7e223c9ba..1e5be670e34b 100644
--- a/pkgs/development/python-modules/flexparser/default.nix
+++ b/pkgs/development/python-modules/flexparser/default.nix
@@ -12,7 +12,6 @@
 
   # checks
   pytestCheckHook,
-  pytest-mpl,
 }:
 
 buildPythonPackage rec {
@@ -36,7 +35,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-    pytest-mpl
   ];
 
   pythonImportsCheck = [ "flexparser" ];
