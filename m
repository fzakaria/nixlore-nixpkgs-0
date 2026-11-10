From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.av: 19.0.1 -> 19.0.2
Date: Tue, 10 Nov 2026 15:53:28 +0000
Message-ID: <586198.patch.d7be3330fdd3@nixpkgs.nixlore.dev>
In-Reply-To: <586198@nixpkgs.nixlore.dev>
References: <586198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586198/commits/d7be3330fdd378ef77c3dced2bee84d5396db256
X-GitHub-Login: HigherOrderLogic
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
