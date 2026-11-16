From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.archinfo: 10.0.5 -> 10.0.7
Date: Mon, 16 Nov 2026 22:48:04 +0000
Message-ID: <589217.patch.e2c1aa6598c5@nixpkgs.nixlore.dev>
In-Reply-To: <589217@nixpkgs.nixlore.dev>
References: <589217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589217/commits/e2c1aa6598c5111d582c71f6ffc68a8c847d0f59
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/angr/archinfo/compare/v10.0.5...v10.0.7
---
 pkgs/development/python-modules/archinfo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/archinfo/default.nix b/pkgs/development/python-modules/archinfo/default.nix
index 75b1baacee84..6be9382e58a1 100644
--- a/pkgs/development/python-modules/archinfo/default.nix
+++ b/pkgs/development/python-modules/archinfo/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage (finalAttrs: {
   pname = "archinfo";
   # Keep angr-management, angr, archinfo, cle, and pyvex in sync.
   # nixpkgs-update: no auto update
-  version = "10.0.5";
+  version = "10.0.7";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "angr";
     repo = "archinfo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iM1w+H+MNoWOjSn0ugGztl0Bn2VoxIkasmna9L43KPc=";
+    hash = "sha256-+0mWoJ4k4yp1fMbS/YgnXoxEx50lIjDUZJji/xnU/xU=";
   };
 
   build-system = [ setuptools ];
