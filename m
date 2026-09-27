From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.anthropic: 1.6.0 -> 1.8.0
Date: Sun, 27 Sep 2026 22:39:40 +0000
Message-ID: <567682.patch.cd4fa6e4951c@nixpkgs.nixlore.dev>
In-Reply-To: <567682@nixpkgs.nixlore.dev>
References: <567682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567682/commits/cd4fa6e4951c87c5f9021f86b1f9c3543caa0d00
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anthropic/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
index 4e34e56ac593..bea437ce633b 100644
--- a/pkgs/development/python-modules/anthropic/default.nix
+++ b/pkgs/development/python-modules/anthropic/default.nix
@@ -10,7 +10,6 @@
 
   # dependencies
   anyio,
-  distro,
   docstring-parser,
   httpx2,
   jiter,
@@ -39,7 +38,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "anthropic";
-  version = "1.6.0";
+  version = "1.8.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -47,7 +46,7 @@ buildPythonPackage (finalAttrs: {
     owner = "anthropics";
     repo = "anthropic-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-q3g+bqgMJuDtR9TETrDXWp/SyyeAdPWnnJxbL4FuFdM=";
+    hash = "sha256-SWZ00mY28wgL4lgtfDVMmhZct5f8rbfU2NXepwwEadY=";
   };
 
   postPatch = ''
@@ -62,7 +61,6 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     anyio
-    distro
     docstring-parser
     httpx2
     jiter
