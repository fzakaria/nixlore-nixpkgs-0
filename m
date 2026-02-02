From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uiprotect: 10.0.1 -> 10.1.0
Date: Mon, 02 Feb 2026 23:07:17 +0000
Message-ID: <486402.patch.ef3feaa3b3ef@nixpkgs.nixlore.dev>
In-Reply-To: <486402@nixpkgs.nixlore.dev>
References: <486402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486402/commits/ef3feaa3b3efbf1df5792636e82571f82ad14d1a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/uilibs/uiprotect/compare/v10.0.1...v10.1.0

Changelog: https://github.com/uilibs/uiprotect/blob/v10.1.0/CHANGELOG.md
---
 pkgs/development/python-modules/uiprotect/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/uiprotect/default.nix b/pkgs/development/python-modules/uiprotect/default.nix
index 54e62ce9af68..bfb7a1b1ecb2 100644
--- a/pkgs/development/python-modules/uiprotect/default.nix
+++ b/pkgs/development/python-modules/uiprotect/default.nix
@@ -40,23 +40,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "uiprotect";
-  version = "10.0.1";
+  version = "10.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "uilibs";
     repo = "uiprotect";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pxxl/NhvJh2Ur8g+25padewvshqSUZmB7vpGmVlH15k=";
+    hash = "sha256-tQeDZMukKg3xL/tGeQ7+Rm3lzNJQEcDkErbLfKnaxN8=";
   };
 
   build-system = [ poetry-core ];
 
-  pythonRelaxDeps = [
-    "aiofiles"
-    "pydantic"
-  ];
-
   dependencies = [
     aiofiles
     aiohttp
