From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.openccu-loom-client: 2026.10.9 -> 2026.10.11
Date: Mon, 02 Nov 2026 20:46:37 +0000
Message-ID: <582407.patch.2041637075b8@nixpkgs.nixlore.dev>
In-Reply-To: <582407@nixpkgs.nixlore.dev>
References: <582407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582407/commits/2041637075b82969d86d0b8855a3d94ee8bbeb7a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/openccu-loom-client/compare/2026.10.9...2026.10.11

Changelog: https://github.com/SukramJ/openccu-loom-client/blob/2026.10.11/changelog.md
---
 .../python-modules/openccu-loom-client/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openccu-loom-client/default.nix b/pkgs/development/python-modules/openccu-loom-client/default.nix
index 54f21f8ee9e9..badbcb413355 100644
--- a/pkgs/development/python-modules/openccu-loom-client/default.nix
+++ b/pkgs/development/python-modules/openccu-loom-client/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openccu-loom-client";
-  version = "2026.10.9";
+  version = "2026.10.11";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
     owner = "SukramJ";
     repo = "openccu-loom-client";
     tag = finalAttrs.version;
-    hash = "sha256-Y1zqO1ELIcyZaIhdiELBKUsbLEop4a8t/r87+U9F69E=";
+    hash = "sha256-pKJ+rkeexSNQkp74uDEXpVMUWmia3tC4FGUAzQqBUwo=";
   };
 
   build-system = [ setuptools ];
