From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymobiledevice3: 6.1.5 -> 6.1.6
Date: Mon, 08 Dec 2025 04:21:39 +0000
Message-ID: <468870.patch.7ff6d7e353af@nixpkgs.nixlore.dev>
In-Reply-To: <468870@nixpkgs.nixlore.dev>
References: <468870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468870/commits/7ff6d7e353af589a991c39bb44da59abcaed9d41
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/doronz88/pymobiledevice3/compare/v6.1.5...v6.1.6

Changelog: https://github.com/doronz88/pymobiledevice3/releases/tag/v6.1.6
---
 pkgs/development/python-modules/pymobiledevice3/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymobiledevice3/default.nix b/pkgs/development/python-modules/pymobiledevice3/default.nix
index 5af5495f66ba..de9d78259d89 100644
--- a/pkgs/development/python-modules/pymobiledevice3/default.nix
+++ b/pkgs/development/python-modules/pymobiledevice3/default.nix
@@ -4,6 +4,7 @@
   click,
   coloredlogs,
   construct,
+  construct-typing,
   cryptography,
   daemonize,
   developer-disk-image,
@@ -47,14 +48,14 @@
 
 buildPythonPackage rec {
   pname = "pymobiledevice3";
-  version = "6.1.5";
+  version = "6.1.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "doronz88";
     repo = "pymobiledevice3";
     tag = "v${version}";
-    hash = "sha256-OxzDamPid+djzAKjwk6iD1kT8rLWl+k23/XtKWjTKIw=";
+    hash = "sha256-RolQCmccQ+i9R5xGw5ah4GIMSVVcEEvRuvXERXejy5Y=";
   };
 
   build-system = [
@@ -67,6 +68,7 @@ buildPythonPackage rec {
     click
     coloredlogs
     construct
+    construct-typing
     cryptography
     daemonize
     developer-disk-image
