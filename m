From: "Kira Shila" <me@kiranshila.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.casatasks: 6.7.5.18 -> 6.7.6.14
Date: Wed, 02 Dec 2026 21:07:34 +0000
Message-ID: <596804.patch.73f9b7d44903@nixpkgs.nixlore.dev>
In-Reply-To: <596804@nixpkgs.nixlore.dev>
References: <596804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596804/commits/73f9b7d44903440d5918c6c69e255f4c3485f4b3
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://casadocs.readthedocs.io/en/v6.7.6/notebooks/introduction.html#Release-Notes
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/casatasks/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/casatasks/default.nix b/pkgs/development/python-modules/casatasks/default.nix
index f778b3340490..9f0636c01f46 100644
--- a/pkgs/development/python-modules/casatasks/default.nix
+++ b/pkgs/development/python-modules/casatasks/default.nix
@@ -9,7 +9,6 @@
   gnused,
   writeShellScript,
   jdk,
-  wheel,
   casatools,
   casaconfig,
   matplotlib,
@@ -21,12 +20,12 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "casatasks";
-  version = "6.7.5.18";
+  version = "6.7.6.14";
 
   src = fetchgit {
     url = "https://open-bitbucket.nrao.edu/scm/casa/casa6.git";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-75oIlaNAyu70KWSjz38LoYAvV7RJgzH/X9uBnGpriF4=";
+    hash = "sha256-ZMcowd7EqP5CO6JNbvbOZ3X9boPKKMUwRL2RBCHTo34=";
     fetchSubmodules = false;
   };
 
@@ -36,7 +35,6 @@ buildPythonPackage (finalAttrs: {
 
   nativeBuildInputs = [
     jdk
-    wheel
     setuptools
     pipInstallHook
   ];
