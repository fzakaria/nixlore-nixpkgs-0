From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.archinfo: 10.0.7 -> 10.0.8
Date: Thu, 03 Dec 2026 17:47:17 +0000
Message-ID: <597140.patch.0fdfed56f82b@nixpkgs.nixlore.dev>
In-Reply-To: <597140@nixpkgs.nixlore.dev>
References: <597140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597140/commits/0fdfed56f82b5f5e98fa0f009de9211bcc3de6ed
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/angr/archinfo/compare/v10.0.7...v10.0.8
---
 pkgs/development/python-modules/archinfo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/archinfo/default.nix b/pkgs/development/python-modules/archinfo/default.nix
index 6be9382e58a1..3e0b2f120bb4 100644
--- a/pkgs/development/python-modules/archinfo/default.nix
+++ b/pkgs/development/python-modules/archinfo/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage (finalAttrs: {
   pname = "archinfo";
   # Keep angr-management, angr, archinfo, cle, and pyvex in sync.
   # nixpkgs-update: no auto update
-  version = "10.0.7";
+  version = "10.0.8";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "angr";
     repo = "archinfo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+0mWoJ4k4yp1fMbS/YgnXoxEx50lIjDUZJji/xnU/xU=";
+    hash = "sha256-pWY2kO7fcd9aQ8G5aNbXVRXmoljYFpfd6Bqd3FuhcsY=";
   };
 
   build-system = [ setuptools ];
