From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyjvcprojector: 1.1.3 -> 2.0.0
Date: Wed, 14 Jan 2026 12:23:15 +0000
Message-ID: <480022.patch.6b93ea713353@nixpkgs.nixlore.dev>
In-Reply-To: <480022@nixpkgs.nixlore.dev>
References: <480022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480022/commits/6b93ea713353dbe4b1db4857d04db0495cd31888
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SteveEasley/pyjvcprojector/compare/v1.1.3...v2.0.0

Changelog: https://github.com/SteveEasley/pyjvcprojector/releases/tag/v2.0.0
---
 .../python-modules/pyjvcprojector/default.nix            | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pyjvcprojector/default.nix b/pkgs/development/python-modules/pyjvcprojector/default.nix
index a511231f6fec..3fdb3414f2c3 100644
--- a/pkgs/development/python-modules/pyjvcprojector/default.nix
+++ b/pkgs/development/python-modules/pyjvcprojector/default.nix
@@ -1,5 +1,4 @@
 {
-  aiodns,
   buildPythonPackage,
   fetchFromGitHub,
   lib,
@@ -10,22 +9,18 @@
 
 buildPythonPackage rec {
   pname = "pyjvcprojector";
-  version = "1.1.3";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SteveEasley";
     repo = "pyjvcprojector";
     tag = "v${version}";
-    hash = "sha256-j8/PHGElJf45SptvIWDt1M1PEkbtHCW3XDQezUHdOM4=";
+    hash = "sha256-c8xhpcr8HmTDTzoGn9vwsvNl2O+EamRbG9Nf6lgqw7c=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [
-    aiodns
-  ];
-
   pythonImportsCheck = [ "jvcprojector" ];
 
   nativeCheckInputs = [
