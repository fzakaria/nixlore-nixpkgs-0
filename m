From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] fixup! python3Packages.sphinxcontrib-video: init at 0.4.2
Date: Sat, 05 Dec 2026 10:01:00 +0000
Message-ID: <597870.patch.d487bcf98c19@nixpkgs.nixlore.dev>
In-Reply-To: <597870@nixpkgs.nixlore.dev>
References: <597870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597870/commits/d487bcf98c19f12cb0a743ff80f7d148379848ab
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinxcontrib-video/default.nix        | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-video/default.nix b/pkgs/development/python-modules/sphinxcontrib-video/default.nix
index 3ce9941b72de..352a4ff4d136 100644
--- a/pkgs/development/python-modules/sphinxcontrib-video/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-video/default.nix
@@ -12,9 +12,8 @@
   sphinx-design,
   beautifulsoup4,
   defusedxml,
-  pytest,
-  pytest-cov,
   pytest-regressions,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -53,9 +52,8 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     beautifulsoup4
     defusedxml
-    pytest
-    pytest-cov
     pytest-regressions
+    pytestCheckHook
   ];
 
   pythonImportsCheck = [
@@ -67,6 +65,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/sphinx-contrib/video";
     changelog = "https://github.com/sphinx-contrib/video/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
-    maintainers = with lib.teams; [ ngi ];
+    teams = with lib.teams; [ ngi ];
   };
 })
