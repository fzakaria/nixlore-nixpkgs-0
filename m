From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.py-opendisplay: 5.5.0 -> 6.1.0
Date: Wed, 06 May 2026 17:37:49 +0000
Message-ID: <517381.patch.f682df77829f@nixpkgs.nixlore.dev>
In-Reply-To: <517381@nixpkgs.nixlore.dev>
References: <517381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517381/commits/f682df77829fd06330a136048437083597e8b654
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OpenDisplay/py-opendisplay/compare/v5.5.0...v6.1.0

Changelog: https://github.com/OpenDisplay/py-opendisplay/releases/tag/v6.1.0
---
 pkgs/development/python-modules/py-opendisplay/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-opendisplay/default.nix b/pkgs/development/python-modules/py-opendisplay/default.nix
index bd4e2f61fae7..65f252fdc927 100644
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
+  version = "6.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OpenDisplay";
     repo = "py-opendisplay";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pPV4Ir9GK++66qq5QGnwyjpBinK7EvI7C7HB14tFDXU=";
+    hash = "sha256-W58knlYitI9Rdk0lKFgRVfrDe0C9uzMo5O0/U3X3mJs=";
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
