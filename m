From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypck: 0.9.14 -> 0.9.15a3
Date: Wed, 26 Aug 2026 07:35:45 +0000
Message-ID: <556665.patch.7616c71b4cba@nixpkgs.nixlore.dev>
In-Reply-To: <556665@nixpkgs.nixlore.dev>
References: <556665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556665/commits/7616c71b4cbaec40f89541d46ce4217d04af67a6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/alengwenus/pypck/releases/tag/0.9.15a3
---
 pkgs/development/python-modules/pypck/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pypck/default.nix b/pkgs/development/python-modules/pypck/default.nix
index 3092fd4432d7..f69c82b7aad4 100644
--- a/pkgs/development/python-modules/pypck/default.nix
+++ b/pkgs/development/python-modules/pypck/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-timeout,
   pytestCheckHook,
@@ -12,18 +11,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pypck";
-  version = "0.9.14";
+  version = "0.9.15a3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "alengwenus";
     repo = "pypck";
     tag = finalAttrs.version;
-    hash = "sha256-SQ9yi8NyvT22Fgaa0FAsJf71XGwGCGPHlzYAXnP1Y44=";
+    hash = "sha256-ep/D0MWHnmoorCYhWxlyd/iEBiSIrWL4aEPPn4uRgDI=";
   };
 
-  nativeBuildInputs = [ pyprojectVersionPatchHook ];
-
   build-system = [ setuptools ];
 
   nativeCheckInputs = [
