From: "fsagbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.orange-canvas-core: add pyqt5 to nativeCheckInputs
Date: Tue, 10 Mar 2026 03:25:28 +0000
Message-ID: <498437.patch.c541577807ea@nixpkgs.nixlore.dev>
In-Reply-To: <498437@nixpkgs.nixlore.dev>
References: <498437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498437/commits/c541577807ead3d14a3fdc2af15462179a9c3250
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/orange-canvas-core/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/orange-canvas-core/default.nix b/pkgs/development/python-modules/orange-canvas-core/default.nix
index cbd34fc8f8aa..38de13c23a59 100644
--- a/pkgs/development/python-modules/orange-canvas-core/default.nix
+++ b/pkgs/development/python-modules/orange-canvas-core/default.nix
@@ -26,6 +26,7 @@
 
   # tests
   qt5,
+  pyqt5,
   pytest-qt,
   pytestCheckHook,
 
@@ -77,6 +78,7 @@ buildPythonPackage rec {
   '';
 
   nativeCheckInputs = [
+    pyqt5
     pytest-qt
     pytestCheckHook
   ];
