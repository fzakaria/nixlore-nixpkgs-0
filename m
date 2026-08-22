From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.ghapi: 1.0.15 -> 2.1.2
Date: Sat, 22 Aug 2026 00:14:26 +0000
Message-ID: <555249.patch.a0d038dde21d@nixpkgs.nixlore.dev>
In-Reply-To: <555249@nixpkgs.nixlore.dev>
References: <555249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555249/commits/a0d038dde21ddcdc8e5ecbd9040b46617b1a83e6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fastai/ghapi/releases/tag/2.1.2
---
 pkgs/development/python-modules/ghapi/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ghapi/default.nix b/pkgs/development/python-modules/ghapi/default.nix
index a75b0af20bc7..6b8587ccb1cf 100644
--- a/pkgs/development/python-modules/ghapi/default.nix
+++ b/pkgs/development/python-modules/ghapi/default.nix
@@ -3,26 +3,28 @@
   buildPythonPackage,
   fetchFromGitHub,
   fastcore,
+  fastspec,
   packaging,
   setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "ghapi";
-  version = "1.0.15";
+  version = "2.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fastai";
     repo = "ghapi";
     tag = finalAttrs.version;
-    hash = "sha256-H1DuoESnGtU3nsKzW3Zj0RdGNXj1bBGpt6W3mprpVeg=";
+    hash = "sha256-o54xFz7AgTGbsI7OSjXx3d/Prv8OPKPBRNSpK6kCrIY=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     fastcore
+    fastspec
     packaging
   ];
 
