From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.superqt: move pyqt5 to optional deps
Date: Tue, 24 Mar 2026 01:04:15 +0000
Message-ID: <502886.patch.64d3ca21d0a1@nixpkgs.nixlore.dev>
In-Reply-To: <502886@nixpkgs.nixlore.dev>
References: <502886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502886/commits/64d3ca21d0a1f4daf1df5480077dafff5249c09a
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b2d704c63ec86bbff91696d5187646dd22d0a3c5)
---
 pkgs/development/python-modules/superqt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/superqt/default.nix b/pkgs/development/python-modules/superqt/default.nix
index aa0109a6b3b2..35eac4d6118d 100644
--- a/pkgs/development/python-modules/superqt/default.nix
+++ b/pkgs/development/python-modules/superqt/default.nix
@@ -37,7 +37,6 @@ buildPythonPackage rec {
 
   dependencies = [
     pygments
-    pyqt5
     qtpy
     typing-extensions
   ];
@@ -47,6 +46,7 @@ buildPythonPackage rec {
     pyside2 = [ pyside2 ];
     pyside6 = [ pyside6 ];
     pyqt6 = [ pyqt6 ];
+    pyqt5 = [ pyqt5 ];
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
