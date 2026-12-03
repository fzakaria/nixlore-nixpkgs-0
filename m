From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python3Packages.pylast: 7.0.2 -> 7.3.0
Date: Thu, 03 Dec 2026 01:25:31 +0000
Message-ID: <596878.patch.ec97ba352111@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/ec97ba352111e16815aa2dfae4f572670ef657ff
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pylast/pylast/compare/7.0.2...7.3.0

Changelog: https://github.com/pylast/pylast/releases/tag/7.3.0
---
 pkgs/development/python-modules/pylast/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pylast/default.nix b/pkgs/development/python-modules/pylast/default.nix
index 27157b779cc4..836d9b4c72ac 100644
--- a/pkgs/development/python-modules/pylast/default.nix
+++ b/pkgs/development/python-modules/pylast/default.nix
@@ -5,7 +5,7 @@
   flaky,
   hatch-vcs,
   hatchling,
-  httpx,
+  httpx2,
   pytest-random-order,
   pytest-recording,
   pytestCheckHook,
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pylast";
-  version = "7.0.2";
+  version = "7.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pylast";
     repo = "pylast";
     tag = version;
-    hash = "sha256-NA49V9s4k0l0icoiKVjxTAdhC+MuNgbbeImAjzGB8Xo=";
+    hash = "sha256-ohs5aSm+sssBN6ubnkiP5kBm/oU/ZSdFImUYgy9mX7s=";
   };
 
   build-system = [
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     hatchling
   ];
 
-  dependencies = [ httpx ];
+  dependencies = [ httpx2 ];
 
   nativeCheckInputs = [
     flaky
