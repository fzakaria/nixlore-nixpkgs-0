From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] python3Packages.standard-pkg-resources: pin to setuptools 80
Date: Sat, 21 Nov 2026 22:08:37 +0000
Message-ID: <591501.patch.2365c08c76b6@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/2365c08c76b6017f8fadfd7909d709231a8aaeed
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ERROR: Error importing plugin "setuptools.tests.fixtures": No module named 'setuptools.tests'
---
 .../python-modules/standard-pkg-resources/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/standard-pkg-resources/default.nix b/pkgs/development/python-modules/standard-pkg-resources/default.nix
index ec2b827bfb87..126461c98a10 100644
--- a/pkgs/development/python-modules/standard-pkg-resources/default.nix
+++ b/pkgs/development/python-modules/standard-pkg-resources/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
+  setuptools_80,
   setuptools-scm,
   jaraco-text,
   packaging,
@@ -32,7 +32,7 @@ buildPythonPackage rec {
   '';
 
   build-system = [
-    setuptools
+    setuptools_80
     setuptools-scm
   ];
 
