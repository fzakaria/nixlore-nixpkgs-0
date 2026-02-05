From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.qpageview: remove unused poppler-qt5 dependency
Date: Thu, 05 Feb 2026 12:58:35 +0000
Message-ID: <487224.patch.1d22b449e65c@nixpkgs.nixlore.dev>
In-Reply-To: <487224@nixpkgs.nixlore.dev>
References: <487224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487224/commits/1d22b449e65cfb06a05400f91385b044f534be3a
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qpageview/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/qpageview/default.nix b/pkgs/development/python-modules/qpageview/default.nix
index a62b0bedbd0b..238c489ca28d 100644
--- a/pkgs/development/python-modules/qpageview/default.nix
+++ b/pkgs/development/python-modules/qpageview/default.nix
@@ -4,7 +4,6 @@
   buildPythonPackage,
   hatchling,
   pyqt6,
-  poppler-qt5,
   pycups,
 }:
 
@@ -24,7 +23,6 @@ buildPythonPackage rec {
 
   dependencies = [
     pyqt6
-    poppler-qt5
     pycups
   ];
 
@@ -33,7 +31,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "qpageview" ];
 
   meta = {
-    description = "Page-based viewer widget for Qt5/PyQt5";
+    description = "Page-based viewer widget for Qt6/PyQt6";
     homepage = "https://github.com/frescobaldi/qpageview";
     changelog = "https://github.com/frescobaldi/qpageview/blob/${src.tag}/ChangeLog";
     license = lib.licenses.gpl3Only;
