From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] python3Packages.dbus-fast: update dependencies
Date: Fri, 13 Feb 2026 22:47:33 +0000
Message-ID: <490250.patch.436a43a9fa42@nixpkgs.nixlore.dev>
In-Reply-To: <490250@nixpkgs.nixlore.dev>
References: <490250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490250/commits/436a43a9fa4276fcb9d9615a6bfef61e8a95e3b7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbus-fast/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/dbus-fast/default.nix b/pkgs/development/python-modules/dbus-fast/default.nix
index 0ac6c194c0db..c8c30ab9839d 100644
--- a/pkgs/development/python-modules/dbus-fast/default.nix
+++ b/pkgs/development/python-modules/dbus-fast/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  async-timeout,
   buildPythonPackage,
   cython,
   dbus,
@@ -41,8 +40,6 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  dependencies = [ async-timeout ];
-
   nativeCheckInputs = [
     dbus
     pytest
