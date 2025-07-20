From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.plopp: 25.07.0 -> 25.07.1
Date: Sun, 20 Jul 2025 09:19:57 +0000
Message-ID: <426862.patch.81e31df5d046@nixpkgs.nixlore.dev>
In-Reply-To: <426862@nixpkgs.nixlore.dev>
References: <426862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426862/commits/81e31df5d0460530dfc119aaebfcc2556a5dda85
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scipp/plopp/compare/refs/tags/25.07.0...refs/tags/25.07.1
---
 pkgs/development/python-modules/plopp/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/plopp/default.nix b/pkgs/development/python-modules/plopp/default.nix
index 50056b6c4f43..0e9ccca930eb 100644
--- a/pkgs/development/python-modules/plopp/default.nix
+++ b/pkgs/development/python-modules/plopp/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
 
   # build-system
   setuptools,
@@ -36,22 +35,15 @@
 
 buildPythonPackage rec {
   pname = "plopp";
-  version = "25.07.0";
+  version = "25.07.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scipp";
     repo = "plopp";
     tag = version;
-    hash = "sha256-SwF0bUU/DAAJ5+0WvZgwqEw6IoaqdbKj0GkCgffGclA=";
+    hash = "sha256-SaUjRyPgh27YfV8Pvj0dA+e+oFcxqMo5LBJAbCy+svI=";
   };
-  patches = [
-    # https://github.com/scipp/plopp/issues/472
-    (fetchpatch {
-      url = "https://github.com/scipp/plopp/commit/7af8cbee85796005f2fea79171ae44aba9a8cfc7.patch";
-      hash = "sha256-uyCV/2tSvcnnw+ak6fT99ru+UrTZXsS3b4YGeXVykAY=";
-    })
-  ];
 
   build-system = [
     setuptools
