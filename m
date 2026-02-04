From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/48] python3Packages.pyfirefly: 0.1.9 -> 0.1.13
Date: Wed, 04 Feb 2026 06:19:28 +0000
Message-ID: <486830.patch.5b59a1535255@nixpkgs.nixlore.dev>
In-Reply-To: <486830@nixpkgs.nixlore.dev>
References: <486830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486830/commits/5b59a1535255a3370e964fa30b59becd16dd7543
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/erwindouna/pyfirefly/compare/v0.1.9...v0.1.13

Changelog: https://github.com/erwindouna/pyfirefly/releases/tag/v0.1.13
---
 pkgs/development/python-modules/pyfirefly/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyfirefly/default.nix b/pkgs/development/python-modules/pyfirefly/default.nix
index d88ffc487328..c937b3f8509d 100644
--- a/pkgs/development/python-modules/pyfirefly/default.nix
+++ b/pkgs/development/python-modules/pyfirefly/default.nix
@@ -3,10 +3,10 @@
   aresponses,
   buildPythonPackage,
   fetchFromGitHub,
+  hatchling,
   lib,
   mashumaro,
   orjson,
-  poetry-core,
   pytest-cov-stub,
   pytestCheckHook,
   syrupy,
@@ -15,17 +15,17 @@
 
 buildPythonPackage rec {
   pname = "pyfirefly";
-  version = "0.1.9";
+  version = "0.1.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "erwindouna";
     repo = "pyfirefly";
     tag = "v${version}";
-    hash = "sha256-VPtXk4sObN5mvZTtmXW+myQ4+Slb285zHMotRkLyhJM=";
+    hash = "sha256-h3p1uP8K/M2DNLapnBlaYmRcYDNzhqdx8507nm7ugqY=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     aiohttp
