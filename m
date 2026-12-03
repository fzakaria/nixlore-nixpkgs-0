From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] python3Packages.google-health-api: 0.10.0 -> 1.1.0
Date: Thu, 03 Dec 2026 01:25:02 +0000
Message-ID: <596878.patch.0d08deba54b5@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/0d08deba54b53b9efd06217b137eff40b88c4460
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/allenporter/python-google-health-api/compare/0.10.0...1.1.0

Changelog: https://github.com/allenporter/python-google-health-api/releases/tag/1.1.0
---
 pkgs/development/python-modules/google-health-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-health-api/default.nix b/pkgs/development/python-modules/google-health-api/default.nix
index 0dce26966751..7c1a4a217fba 100644
--- a/pkgs/development/python-modules/google-health-api/default.nix
+++ b/pkgs/development/python-modules/google-health-api/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-health-api";
-  version = "0.10.0";
+  version = "1.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -26,7 +26,7 @@ buildPythonPackage (finalAttrs: {
     owner = "allenporter";
     repo = "python-google-health-api";
     tag = finalAttrs.version;
-    hash = "sha256-iuCbplWZ+OPA5YH81PTFHqIwRRs5DkeHFTgPvQZVYb0=";
+    hash = "sha256-y5pKyrenGryp1grs3PMG2wT9B418NTvV/vSPs9p/zso=";
   };
 
   build-system = [ setuptools ];
