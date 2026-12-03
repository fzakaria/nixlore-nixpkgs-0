From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] python3Packages.pysmartthings: 4.0.3 -> 4.1.0
Date: Thu, 03 Dec 2026 01:25:36 +0000
Message-ID: <596878.patch.f87436702787@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/f87436702787f3feb2779ba5f912f9f7893da086
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pySmartThings/pysmartthings/compare/v4.0.3...v4.1.0

Changelog: https://github.com/pySmartThings/pysmartthings/releases/tag/v4.1.0
---
 pkgs/development/python-modules/pysmartthings/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysmartthings/default.nix b/pkgs/development/python-modules/pysmartthings/default.nix
index 1b26f3557462..e012c68af53a 100644
--- a/pkgs/development/python-modules/pysmartthings/default.nix
+++ b/pkgs/development/python-modules/pysmartthings/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysmartthings";
-  version = "4.0.3";
+  version = "4.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
     owner = "pySmartThings";
     repo = "pysmartthings";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CltBrBmyNfCz0Ogpu2/NAZzH6zEk69mhBbanB4h0Abg=";
+    hash = "sha256-8D+Xtd7y105z7+q+3zTXC2anasi2uYZzISOtmweGA6Q=";
   };
 
   build-system = [ hatchling ];
