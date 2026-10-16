From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.photutils: 3.0.0 -> 3.1.0
Date: Fri, 16 Oct 2026 20:51:06 +0000
Message-ID: <574979.patch.b18e13b7a15f@nixpkgs.nixlore.dev>
In-Reply-To: <574979@nixpkgs.nixlore.dev>
References: <574979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574979/commits/b18e13b7a15ffe8bf4629ff7fda1bf754d3fd082
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/astropy/photutils/compare/3.0.0...3.1.0

Changelog: https://github.com/astropy/photutils/blob/3.1.0/CHANGES.rst
---
 pkgs/development/python-modules/photutils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/photutils/default.nix b/pkgs/development/python-modules/photutils/default.nix
index e0331e247265..96e87b314675 100644
--- a/pkgs/development/python-modules/photutils/default.nix
+++ b/pkgs/development/python-modules/photutils/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "photutils";
-  version = "3.0.0";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "astropy";
     repo = "photutils";
     tag = finalAttrs.version;
-    hash = "sha256-jfmC3pAQa/PrdEUa7QSYGW5zWzX43ghYCpmgRYup/Ks=";
+    hash = "sha256-yLWa5qp0vcLeHQ6/bMZQMgmlUfT3IRzlJHbyMlonaII=";
   };
 
   build-system = [
