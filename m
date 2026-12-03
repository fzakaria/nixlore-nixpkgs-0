From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] python3Packages.av: 19.0.1 -> 19.0.2
Date: Thu, 03 Dec 2026 01:24:44 +0000
Message-ID: <596878.patch.2f864f4c9d8e@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/2f864f4c9d8eeb8ca3834dc3ebeb9b2b25b51a65
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PyAV-Org/PyAV/compare/v19.0.1...v19.0.2

Changelog: https://github.com/PyAV-Org/PyAV/blob/v19.0.2/CHANGELOG.rst
---
 pkgs/development/python-modules/av/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/av/default.nix b/pkgs/development/python-modules/av/default.nix
index fbd683ad2c0a..0d96defe46d7 100644
--- a/pkgs/development/python-modules/av/default.nix
+++ b/pkgs/development/python-modules/av/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "av";
-  version = "19.0.1";
+  version = "19.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyAV-Org";
     repo = "PyAV";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QH/cHXR6Vo/Bg5tiwq2Avjb0ITTBWodgpAgqJGpvzh4=";
+    hash = "sha256-vCrlozqBMevKIszzH9bngyL2i810YJBPrO40kd0Q/vA=";
   };
 
   build-system = [
