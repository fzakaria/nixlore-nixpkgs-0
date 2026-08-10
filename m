From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.openccu-loom-client: 2026.8.6 -> 2026.8.9
Date: Mon, 10 Aug 2026 20:42:35 +0000
Message-ID: <551262.patch.a551667fcc6f@nixpkgs.nixlore.dev>
In-Reply-To: <551262@nixpkgs.nixlore.dev>
References: <551262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551262/commits/a551667fcc6f8342b6efb692092920c335f00089
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/openccu-loom-client/compare/2026.8.6...2026.8.9

Changelog: https://github.com/SukramJ/openccu-loom-client/blob/2026.8.9/changelog.md
---
 .../python-modules/openccu-loom-client/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openccu-loom-client/default.nix b/pkgs/development/python-modules/openccu-loom-client/default.nix
index e942c86847b9..f98a83c418fc 100644
--- a/pkgs/development/python-modules/openccu-loom-client/default.nix
+++ b/pkgs/development/python-modules/openccu-loom-client/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openccu-loom-client";
-  version = "2026.8.6";
+  version = "2026.8.9";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     owner = "SukramJ";
     repo = "openccu-loom-client";
     tag = finalAttrs.version;
-    hash = "sha256-Vd6eyYO+nOADSBWVzOLFk7kakonsXYqs4qwIworZ384=";
+    hash = "sha256-wV9CVMBmztDHmg7kxYwELW+yDiJLBElvgnAvMGaGjoY=";
   };
 
   build-system = [ setuptools ];
