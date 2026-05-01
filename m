From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python3Packages.zigpy-xbee: tests depend on pyserial-asyncio-fast
Date: Fri, 01 May 2026 20:48:02 +0000
Message-ID: <515610.patch.5ad3d77d17ba@nixpkgs.nixlore.dev>
In-Reply-To: <515610@nixpkgs.nixlore.dev>
References: <515610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515610/commits/5ad3d77d17ba57b48b33fc9a327fe0dfd3f2d184
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zigpy-xbee/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/zigpy-xbee/default.nix b/pkgs/development/python-modules/zigpy-xbee/default.nix
index 7ff1921c72b9..37d64f73dca5 100644
--- a/pkgs/development/python-modules/zigpy-xbee/default.nix
+++ b/pkgs/development/python-modules/zigpy-xbee/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pytest-asyncio,
   pytestCheckHook,
+  pyserial-asyncio-fast,
   setuptools,
   zigpy,
 }:
@@ -35,6 +36,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytest-asyncio
     pytestCheckHook
+    pyserial-asyncio-fast
   ];
 
   disabledTests = [
