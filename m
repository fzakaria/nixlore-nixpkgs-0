From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/39] python3Packages.comfy-aimdo: 0.2.9 -> 0.4.10
Date: Wed, 10 Sep 2025 17:58:44 +0000
Message-ID: <441841.patch.51e4af8ce85c@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/51e4af8ce85c08f5a3fc7e63e2faa365ba296e4b
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/comfy-aimdo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/comfy-aimdo/default.nix b/pkgs/development/python-modules/comfy-aimdo/default.nix
index 1b5c490070c9..8ec3d5ebe62f 100644
--- a/pkgs/development/python-modules/comfy-aimdo/default.nix
+++ b/pkgs/development/python-modules/comfy-aimdo/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "comfy-aimdo";
-  version = "0.2.9";
+  version = "0.4.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Comfy-Org";
     repo = "comfy-aimdo";
     tag = "v${version}";
-    hash = "sha256-MO0YRaCZugGKqsfZs01XFjklXWjQrsSHDzFt5f2J/tQ=";
+    hash = "sha256-57z8NrEabc0RrTJavbdbpOZSLkNarPA2D+hZ+WUS4r4=";
   };
   build-system = [
     setuptools
