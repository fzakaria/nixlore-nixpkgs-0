From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/73] python3Packages.py-opendisplay: 5.5.0 -> 5.9.0
Date: Wed, 06 May 2026 16:42:23 +0000
Message-ID: <517365.patch.979f446dcf73@nixpkgs.nixlore.dev>
In-Reply-To: <517365@nixpkgs.nixlore.dev>
References: <517365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517365/commits/979f446dcf73da60744d80540963d314517ff13f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OpenDisplay/py-opendisplay/compare/v5.5.0...v5.9.0

Changelog: https://github.com/OpenDisplay/py-opendisplay/releases/tag/v5.9.0
---
 pkgs/development/python-modules/py-opendisplay/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-opendisplay/default.nix b/pkgs/development/python-modules/py-opendisplay/default.nix
index bd4e2f61fae7..13c8252a8884 100644
--- a/pkgs/development/python-modules/py-opendisplay/default.nix
+++ b/pkgs/development/python-modules/py-opendisplay/default.nix
@@ -5,6 +5,7 @@
   hatchling,
   bleak,
   bleak-retry-connector,
+  cryptography,
   epaper-dithering,
   numpy,
   pillow,
@@ -14,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "py-opendisplay";
-  version = "5.5.0";
+  version = "5.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OpenDisplay";
     repo = "py-opendisplay";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pPV4Ir9GK++66qq5QGnwyjpBinK7EvI7C7HB14tFDXU=";
+    hash = "sha256-7YR+VPCsmuDJaWdToCytg8zsIDkKVRiQnVlmWtBzqrA=";
   };
 
   build-system = [ hatchling ];
@@ -29,6 +30,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     bleak
     bleak-retry-connector
+    cryptography
     epaper-dithering
     numpy
     pillow
