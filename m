From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.openccu-loom-client: 2026.7.6 -> 2026.8.6
Date: Sun, 09 Aug 2026 19:04:37 +0000
Message-ID: <550874.patch.704bb4c7a9a2@nixpkgs.nixlore.dev>
In-Reply-To: <550874@nixpkgs.nixlore.dev>
References: <550874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550874/commits/704bb4c7a9a2e744b18e06d340441af47677e2f2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/openccu-loom-client/compare/2026.7.6...2026.8.6

Changelog: https://github.com/SukramJ/openccu-loom-client/blob/2026.8.6/changelog.md
---
 .../python-modules/openccu-loom-client/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openccu-loom-client/default.nix b/pkgs/development/python-modules/openccu-loom-client/default.nix
index fe7e60bd734b..e942c86847b9 100644
--- a/pkgs/development/python-modules/openccu-loom-client/default.nix
+++ b/pkgs/development/python-modules/openccu-loom-client/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openccu-loom-client";
-  version = "2026.7.6";
+  version = "2026.8.6";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     owner = "SukramJ";
     repo = "openccu-loom-client";
     tag = finalAttrs.version;
-    hash = "sha256-zeWZYYu/TdGr0OpAmiu0HMsXjf79TDy8lPNPm8x5urY=";
+    hash = "sha256-Vd6eyYO+nOADSBWVzOLFk7kakonsXYqs4qwIworZ384=";
   };
 
   build-system = [ setuptools ];
