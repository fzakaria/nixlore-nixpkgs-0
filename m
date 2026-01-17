From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ufo2ft: 3.6.8 -> 3.7.0
Date: Sat, 17 Jan 2026 23:33:49 +0000
Message-ID: <481178.patch.0fe8390e5dd1@nixpkgs.nixlore.dev>
In-Reply-To: <481178@nixpkgs.nixlore.dev>
References: <481178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481178/commits/0fe8390e5dd1fe0573aa43849f22b780ba4a1416
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs: - https://github.com/googlefonts/ufo2ft/releases/tag/v3.6.9
            - https://github.com/googlefonts/ufo2ft/releases/tag/v3.7.0
---
 pkgs/development/python-modules/ufo2ft/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ufo2ft/default.nix b/pkgs/development/python-modules/ufo2ft/default.nix
index 87341a5120f4..1075c7afc980 100644
--- a/pkgs/development/python-modules/ufo2ft/default.nix
+++ b/pkgs/development/python-modules/ufo2ft/default.nix
@@ -18,22 +18,20 @@
 
 buildPythonPackage rec {
   pname = "ufo2ft";
-  version = "3.6.8";
+  version = "3.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "ufo2ft";
     tag = "v${version}";
-    hash = "sha256-Qng6r+STE/Xz5T0kEwbj2eFDyWtIdH/I4wa6eO0epFc=";
+    hash = "sha256-PHd4l3kbWdJmtZMF9gKbz5DtdaaO3C/Rldw3pdMJJC0=";
   };
 
   build-system = [
     setuptools-scm
   ];
 
-  pythonRelaxDeps = [ "cffsubr" ];
-
   dependencies = [
     cu2qu
     fontmath
