From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.aiohomematic: 2026.4.6 -> 2026.5.11
Date: Thu, 07 May 2026 00:19:14 +0000
Message-ID: <517482.patch.a812420d17f7@nixpkgs.nixlore.dev>
In-Reply-To: <517482@nixpkgs.nixlore.dev>
References: <517482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517482/commits/a812420d17f70eecce90109040b9350e0ef2c302
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/aiohomematic/compare/2026.4.6...2026.5.11

Changelog: https://github.com/SukramJ/aiohomematic/blob/2026.5.11/changelog.md
---
 pkgs/development/python-modules/aiohomematic/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomematic/default.nix b/pkgs/development/python-modules/aiohomematic/default.nix
index 43e343eea57d..d226d6ebaed6 100644
--- a/pkgs/development/python-modules/aiohomematic/default.nix
+++ b/pkgs/development/python-modules/aiohomematic/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   freezegun,
+  openccu-data,
   orjson,
   pydantic,
   pydevccu,
@@ -18,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "aiohomematic";
-  version = "2026.4.6";
+  version = "2026.5.11";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -27,13 +28,14 @@ buildPythonPackage rec {
     owner = "SukramJ";
     repo = "aiohomematic";
     tag = version;
-    hash = "sha256-R7hQprIAK7Xs+XpmMecAGGrAYzfBk+fQo17tkByC0Kc=";
+    hash = "sha256-Ua7/sLhL0mbZvJwx+TNfXoP+z+jE2TyCO3DqsFpPe6A=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     aiohttp
+    openccu-data
     orjson
     pydantic
     python-slugify
