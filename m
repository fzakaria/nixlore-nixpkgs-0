From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] python3Packages.authlib: 1.7.2 -> 1.8.0
Date: Thu, 29 Oct 2026 01:00:57 +0000
Message-ID: <580329.patch.597a4f8a703a@nixpkgs.nixlore.dev>
In-Reply-To: <580329@nixpkgs.nixlore.dev>
References: <580329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580329/commits/597a4f8a703a72d834af3768636c7e82751d325e
X-GitHub-Login: OscarLezcano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lepture/authlib/blob/v1.8.0/docs/upgrades/changelog.rst

Fixes: CVE-2026-96760
(cherry picked from commit 1a9ba8d7e0453bce35f153cbaa26120d79bdcb2e)
---
 pkgs/development/python-modules/authlib/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/authlib/default.nix b/pkgs/development/python-modules/authlib/default.nix
index ad43273b5d7a..45754efc55e7 100644
--- a/pkgs/development/python-modules/authlib/default.nix
+++ b/pkgs/development/python-modules/authlib/default.nix
@@ -6,7 +6,7 @@
   fetchFromGitHub,
   flask-sqlalchemy,
   flask,
-  httpx,
+  httpx2,
   joserfc,
   mock,
   django,
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "authlib";
-  version = "1.7.2";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lepture";
     repo = "authlib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FLSe9piZoFlOAutzoMcgygbsJsR8uSlZWqdNBU6D+aE=";
+    hash = "sha256-/RfE5RKzQnZRe+V3ZTBu+890tV1Ybcd8SnazKMG0jQc=";
   };
 
   build-system = [ setuptools ];
@@ -47,7 +47,7 @@ buildPythonPackage (finalAttrs: {
       cachelib
       django
       flask
-      httpx
+      httpx2
       requests
       starlette
     ]
