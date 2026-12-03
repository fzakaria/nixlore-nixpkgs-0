From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] python3Packages.spinev-ble: 0.5.0 -> 0.7.0
Date: Thu, 03 Dec 2026 01:25:59 +0000
Message-ID: <596878.patch.3ce9344aab20@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/3ce9344aab20b65750ad54e81b05b02a635f49da
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Dr-Blank/spinev-ble/compare/v0.5.0...v0.7.0

Changelog: https://github.com/Dr-Blank/spinev-ble/releases/tag/v0.7.0
---
 pkgs/development/python-modules/spinev-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spinev-ble/default.nix b/pkgs/development/python-modules/spinev-ble/default.nix
index 8b904d06e884..f88e425e1a7a 100644
--- a/pkgs/development/python-modules/spinev-ble/default.nix
+++ b/pkgs/development/python-modules/spinev-ble/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "spinev-ble";
-  version = "0.5.0";
+  version = "0.7.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Dr-Blank";
     repo = "spinev-ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xQtSoFN5jktW5M+ZIwdRQCcHe4ocLH4YiSogviz4v1E=";
+    hash = "sha256-qHvM82AXY0zqZ53fbb2ZITeoqmhs3z8+D2jHDPGyg+w=";
   };
 
   build-system = [ hatchling ];
