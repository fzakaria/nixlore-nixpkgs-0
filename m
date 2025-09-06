From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.moto: 5.1.9 -> 5.1.11
Date: Sat, 06 Sep 2025 04:24:32 +0000
Message-ID: <440582.patch.f090e19e031a@nixpkgs.nixlore.dev>
In-Reply-To: <440582@nixpkgs.nixlore.dev>
References: <440582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440582/commits/f090e19e031a586a5ff635ffab14315ed4819212
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/getmoto/moto/compare/5.1.9...5.1.11

Changelog: https://github.com/getmoto/moto/blob/5.1.11/CHANGELOG.md
---
 pkgs/development/python-modules/moto/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/moto/default.nix b/pkgs/development/python-modules/moto/default.nix
index bf54158febbf..406037dfcfc8 100644
--- a/pkgs/development/python-modules/moto/default.nix
+++ b/pkgs/development/python-modules/moto/default.nix
@@ -26,7 +26,6 @@
   pytest-xdist,
   pytestCheckHook,
   python-dateutil,
-  pythonOlder,
   pyyaml,
   requests,
   responses,
@@ -37,16 +36,14 @@
 
 buildPythonPackage rec {
   pname = "moto";
-  version = "5.1.9";
+  version = "5.1.11";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "getmoto";
     repo = "moto";
     tag = version;
-    hash = "sha256-UbCSGpvS8Jvpe8iV1rVplSoGykHSup9pVTd3odbPq6Y=";
+    hash = "sha256-krZrPzH8/pOGvQTcofT2TzyytDXs9FTpqh9JK0QN44E=";
   };
 
   build-system = [
