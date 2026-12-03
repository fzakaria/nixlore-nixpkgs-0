From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] python3Packages.python-overseerr: 0.9.0 -> 0.10.1
Date: Thu, 03 Dec 2026 01:25:46 +0000
Message-ID: <596878.patch.ae71e0e94afa@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/ae71e0e94afa477ac5b8b95d818bf0dd283f5e0d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/joostlek/python-overseerr/compare/v0.9.0...v0.10.1

Changelog: https://github.com/joostlek/python-overseerr/releases/tag/v0.10.1
---
 .../python-modules/python-overseerr/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-overseerr/default.nix b/pkgs/development/python-modules/python-overseerr/default.nix
index 8e602deb7f53..82342c4b4ba3 100644
--- a/pkgs/development/python-modules/python-overseerr/default.nix
+++ b/pkgs/development/python-modules/python-overseerr/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   aiohttp,
-  aioresponses,
+  aiointercept,
   buildPythonPackage,
   fetchFromGitHub,
   mashumaro,
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-overseerr";
-  version = "0.9.0";
+  version = "0.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "joostlek";
     repo = "python-overseerr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9sJWglF1EqwXG0Cj1hOtNE2dYTmxIZoVWHYT5I4RQu0=";
+    hash = "sha256-d2qAz6+ObFBnUOZKLNd+J6iGaedJ+Blf/pEQT7hiM7E=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
@@ -39,7 +39,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    aioresponses
+    aiointercept
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
