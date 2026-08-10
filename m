From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.openccu-loom-types: 0.3.3 -> 0.3.10
Date: Mon, 10 Aug 2026 20:42:36 +0000
Message-ID: <551262.patch.ce5c4fbdb7bf@nixpkgs.nixlore.dev>
In-Reply-To: <551262@nixpkgs.nixlore.dev>
References: <551262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551262/commits/ce5c4fbdb7bf2dfbb14f28fbaeb6e549bd28fca6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/openccu-loom-types/compare/v0.3.3...v0.3.10

Changelog: https://github.com/SukramJ/openccu-loom-types/blob/v0.3.10/changelog.md
---
 .../development/python-modules/openccu-loom-types/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openccu-loom-types/default.nix b/pkgs/development/python-modules/openccu-loom-types/default.nix
index 171851117e26..5e97fda1c71f 100644
--- a/pkgs/development/python-modules/openccu-loom-types/default.nix
+++ b/pkgs/development/python-modules/openccu-loom-types/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openccu-loom-types";
-  version = "0.3.3";
+  version = "0.3.10";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
     owner = "SukramJ";
     repo = "openccu-loom-types";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-67OVl9+cP+/CmlwzfdwVYzWhL/XDQ8zE8ZLyU1bSm0s=";
+    hash = "sha256-dEqDQW+WllrhE2bBzVflQSy39SeRGhBhNTBvi4OVxSw=";
   };
 
   build-system = [ setuptools ];
