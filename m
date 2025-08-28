From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.optuna: 4.4.0 -> 4.5.0
Date: Thu, 28 Aug 2025 10:50:20 +0000
Message-ID: <437881.patch.3311f2a5cc67@nixpkgs.nixlore.dev>
In-Reply-To: <437881@nixpkgs.nixlore.dev>
References: <437881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437881/commits/3311f2a5cc6737b6050e2d935269d4fa4a830677
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/optuna/optuna/compare/v4.4.0...v4.5.0

Changelog: https://github.com/optuna/optuna/releases/tag/v4.5.0
---
 pkgs/development/python-modules/optuna/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/optuna/default.nix b/pkgs/development/python-modules/optuna/default.nix
index 7bc6f58ee068..a7407fdec887 100644
--- a/pkgs/development/python-modules/optuna/default.nix
+++ b/pkgs/development/python-modules/optuna/default.nix
@@ -43,14 +43,14 @@
 
 buildPythonPackage rec {
   pname = "optuna";
-  version = "4.4.0";
+  version = "4.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "optuna";
     repo = "optuna";
     tag = "v${version}";
-    hash = "sha256-S9F9xni1cnmIbWu5n7BFvUCvQmBP3iBYS1ntg6vQ8ZQ=";
+    hash = "sha256-qaCOpqKRepm/a1Nh98PV6RcRkadLK5E429pn1zaWQDA=";
   };
 
   build-system = [
@@ -138,6 +138,8 @@ buildPythonPackage rec {
     "test_visualizations_with_single_objectives"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "optuna" ];
 
   meta = {
