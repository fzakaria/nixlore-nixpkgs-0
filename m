From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pkginfo: 1.13.3 -> 2.0
Date: Thu, 29 Oct 2026 03:56:50 +0000
Message-ID: <580372.patch.28407948ebfc@nixpkgs.nixlore.dev>
In-Reply-To: <580372@nixpkgs.nixlore.dev>
References: <580372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580372/commits/28407948ebfc3527ce58abc06b81dab38733a809
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://pypi.org/project/pkginfo/#pkginfo-changelog
---
 pkgs/development/python-modules/pkginfo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pkginfo/default.nix b/pkgs/development/python-modules/pkginfo/default.nix
index 3e949638c754..dfa5ed8a5f7f 100644
--- a/pkgs/development/python-modules/pkginfo/default.nix
+++ b/pkgs/development/python-modules/pkginfo/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pkginfo";
-  version = "1.13.3";
+  version = "2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-rXTMgYSyi3ewbMzEk2H9D9xW/YfjB0Jc4cK3WW2+MYU=";
+    hash = "sha256-97TyZ4gXhVgskjYxoPp+J1sNOQpcurVKpOwOzH7ds3U=";
   };
 
   build-system = [ setuptools ];
