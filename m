From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python3Packages.systembridgeconnector: 5.20.0 -> 5.32.1
Date: Thu, 03 Dec 2026 01:26:01 +0000
Message-ID: <596878.patch.29f2f5dd1f40@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/29f2f5dd1f40e9a37732b10bccf19144be8bec46
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/timmo001/system-bridge/compare/5.20.0...5.32.1

Changelog: https://github.com/timmo001/system-bridge/releases/tag/5.32.1
---
 .../python-modules/systembridgeconnector/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/systembridgeconnector/default.nix b/pkgs/development/python-modules/systembridgeconnector/default.nix
index 8b1438166019..916344dab59c 100644
--- a/pkgs/development/python-modules/systembridgeconnector/default.nix
+++ b/pkgs/development/python-modules/systembridgeconnector/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "systembridgeconnector";
-  version = "5.20.0";
+  version = "5.32.1";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "timmo001";
     repo = "system-bridge";
     tag = version;
-    hash = "sha256-Cm03PEl99dMhljOvvb7ziXMrsaqsNMVKgvtOUVBBf/E=";
+    hash = "sha256-E5TbDUU48gp/+zG0uQtWJAQNsYwKdyn4gmqgQLwlaz8=";
   };
 
   sourceRoot = "${src.name}/connector/python";
