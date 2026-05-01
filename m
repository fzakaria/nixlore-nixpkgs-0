From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyezvizapi: 1.0.4.5 -> 1.0.4.7
Date: Fri, 01 May 2026 15:58:32 +0000
Message-ID: <515520.patch.754a7877c5dd@nixpkgs.nixlore.dev>
In-Reply-To: <515520@nixpkgs.nixlore.dev>
References: <515520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515520/commits/754a7877c5dd4645fd5c7b6d1a751a09f19fd750
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/RenierM26/pyEzvizApi/compare/v1.0.4.5...v1.0.4.7

Changelog: https://github.com/RenierM26/pyEzvizApi/blob/v1.0.4.7/CHANGELOG.md
---
 pkgs/development/python-modules/pyezvizapi/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyezvizapi/default.nix b/pkgs/development/python-modules/pyezvizapi/default.nix
index d09289013d3c..dd2a079865d3 100644
--- a/pkgs/development/python-modules/pyezvizapi/default.nix
+++ b/pkgs/development/python-modules/pyezvizapi/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pyezvizapi";
-  version = "1.0.4.5";
+  version = "1.0.4.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "RenierM26";
     repo = "pyEzvizApi";
-    tag = version;
-    hash = "sha256-mzEZQmdhS/vJTFMgDSLaLqKos0ui2pFkcSToy5B8yrw=";
+    tag = "v${version}";
+    hash = "sha256-1VEEi0ZGPFypw2w78B5PPN5Wv6enPudOAHDQ6KkkfTw=";
   };
 
   build-system = [ setuptools ];
@@ -40,7 +40,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python interface for for Ezviz cameras";
     homepage = "https://github.com/RenierM26/pyEzvizApi";
-    changelog = "https://github.com/RenierM26/pyEzvizApi/releases/tag/${src.tag}";
+    changelog = "https://github.com/RenierM26/pyEzvizApi/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ dotlambda ];
     mainProgram = "pyezviz";
