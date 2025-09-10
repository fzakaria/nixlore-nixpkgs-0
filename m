From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/39] python3Packages.comfy-aimdo: 0.2.4 -> 0.2.9
Date: Wed, 10 Sep 2025 17:58:41 +0000
Message-ID: <441841.patch.fc6c6ed4b044@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/fc6c6ed4b0446e207fe518fe6d3e419b9dcad0b5
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Comfy-Org/comfy-aimdo/compare/v0.2.4...v0.2.9
---
 pkgs/development/python-modules/comfy-aimdo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/comfy-aimdo/default.nix b/pkgs/development/python-modules/comfy-aimdo/default.nix
index ced88cc5c9d3..1b5c490070c9 100644
--- a/pkgs/development/python-modules/comfy-aimdo/default.nix
+++ b/pkgs/development/python-modules/comfy-aimdo/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "comfy-aimdo";
-  version = "0.2.4";
+  version = "0.2.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Comfy-Org";
     repo = "comfy-aimdo";
     tag = "v${version}";
-    hash = "sha256-Swn6uzWCVjGoPuyHSTANNKDy9IrTAFSHbDxi/abP+5c=";
+    hash = "sha256-MO0YRaCZugGKqsfZs01XFjklXWjQrsSHDzFt5f2J/tQ=";
   };
   build-system = [
     setuptools
