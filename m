From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.testscenarios: use setuptools_80
Date: Sat, 11 Jul 2026 08:44:35 +0000
Message-ID: <540677.patch.03f4545098e4@nixpkgs.nixlore.dev>
In-Reply-To: <540677@nixpkgs.nixlore.dev>
References: <540677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540677/commits/03f4545098e42a39ace184263f0584d162b1f98a
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For jenkins-job-builder.
---
 pkgs/development/python-modules/testscenarios/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/testscenarios/default.nix b/pkgs/development/python-modules/testscenarios/default.nix
index 1daf777f6ede..593bae899e54 100644
--- a/pkgs/development/python-modules/testscenarios/default.nix
+++ b/pkgs/development/python-modules/testscenarios/default.nix
@@ -5,7 +5,7 @@
 
   # build-system
   pbr,
-  setuptools,
+  setuptools_80,
 
   # dependencies
   testtools,
@@ -32,7 +32,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     pbr
-    setuptools
+    setuptools_80
   ];
 
   propagatedBuildInputs = [
