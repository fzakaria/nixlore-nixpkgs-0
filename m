From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] python3Packages.aioamazondevices: 17.3.2 -> 18.0.4
Date: Thu, 03 Dec 2026 01:24:25 +0000
Message-ID: <596878.patch.a4002ff7b2b7@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/a4002ff7b2b7519502395ec5567af649f672be8f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/chemelli74/aioamazondevices/compare/v17.3.2...v18.0.4

Changelog: https://github.com/chemelli74/aioamazondevices/blob/v18.0.4/CHANGELOG.md
---
 pkgs/development/python-modules/aioamazondevices/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioamazondevices/default.nix b/pkgs/development/python-modules/aioamazondevices/default.nix
index a4342d6c2070..fe75b440d3d3 100644
--- a/pkgs/development/python-modules/aioamazondevices/default.nix
+++ b/pkgs/development/python-modules/aioamazondevices/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioamazondevices";
-  version = "17.3.2";
+  version = "18.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chemelli74";
     repo = "aioamazondevices";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U1qYJL7wCVOnuFv9pGvvbT9ixD/UoZ5IioFsaPf4qZM=";
+    hash = "sha256-fzjI8xNUFO/F5k2SN+CHb6lLvqFx0tjEF9Tv3QHYBOE=";
   };
 
   postPatch = ''
