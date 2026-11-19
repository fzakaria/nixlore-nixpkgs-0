From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.cachecontrol: 0.14.4 -> 0.15.0
Date: Thu, 19 Nov 2026 06:28:51 +0000
Message-ID: <590240.patch.1dd52d1a9db5@nixpkgs.nixlore.dev>
In-Reply-To: <590240@nixpkgs.nixlore.dev>
References: <590240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590240/commits/1dd52d1a9db50d8e38f1b144fd08fc35cf412c7f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/psf/cachecontrol/compare/v0.14.4...v0.15.0

Changelog: https://github.com/psf/cachecontrol/releases/tag/v0.15.0
---
 pkgs/development/python-modules/cachecontrol/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cachecontrol/default.nix b/pkgs/development/python-modules/cachecontrol/default.nix
index 30a305ac2db9..5c3b351d3bcd 100644
--- a/pkgs/development/python-modules/cachecontrol/default.nix
+++ b/pkgs/development/python-modules/cachecontrol/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "cachecontrol";
-  version = "0.14.4";
+  version = "0.15.0";
   pyproject = true;
 
   __darwinAllowLocalNetworking = true;
@@ -22,12 +22,12 @@ buildPythonPackage rec {
     owner = "psf";
     repo = "cachecontrol";
     tag = "v${version}";
-    hash = "sha256-627SqJocVOO0AfI8vswPqOr15MA/Lx7RLAdRAXzWu84=";
+    hash = "sha256-NT+XHQmRC0uDrwi3ia1SumcHjcLqxOvtvZOCnUjf1Tw=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.9.6,<0.10.0" uv_build
+      --replace-fail "uv_build>=0.9.6,<0.14.0" uv_build
   '';
 
   build-system = [ uv-build ];
