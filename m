From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.zha: 0.0.81 -> 0.0.83
Date: Wed, 07 Jan 2026 11:50:32 +0000
Message-ID: <477715.patch.83fec9d2483d@nixpkgs.nixlore.dev>
In-Reply-To: <477715@nixpkgs.nixlore.dev>
References: <477715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477715/commits/83fec9d2483db3e702d68148d37a51c031dc26e9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zigpy/zha/compare/0.0.81...0.0.83

Changelog: https://github.com/zigpy/zha/releases/tag/0.0.83
---
 pkgs/development/python-modules/zha/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zha/default.nix b/pkgs/development/python-modules/zha/default.nix
index 845e02c55a04..bc3b4de08497 100644
--- a/pkgs/development/python-modules/zha/default.nix
+++ b/pkgs/development/python-modules/zha/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   freezegun,
+  looptime,
   pyserial,
   pyserial-asyncio-fast,
   pytest-asyncio_0,
@@ -22,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "zha";
-  version = "0.0.81";
+  version = "0.0.83";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -31,7 +32,7 @@ buildPythonPackage rec {
     owner = "zigpy";
     repo = "zha";
     tag = version;
-    hash = "sha256-MsuCzb2jIjZh24tXUz0fE9MgstuvmUOIWEC0s1jRoow=";
+    hash = "sha256-/poB5dkD5bta/GWOah6+bz+w++C1NWf649TUzqvDfU0=";
   };
 
   postPatch = ''
@@ -58,6 +59,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     freezegun
+    looptime
     pytest-asyncio_0
     pytest-timeout
     pytest-xdist
