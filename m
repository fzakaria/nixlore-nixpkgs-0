From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gwcs: reduce test dependencies
Date: Mon, 26 Jan 2026 20:37:37 +0000
Message-ID: <484142.patch.2096f0ec79e1@nixpkgs.nixlore.dev>
In-Reply-To: <484142@nixpkgs.nixlore.dev>
References: <484142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484142/commits/2096f0ec79e12a4dbd33be02e126492a43d5287c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gwcs/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/gwcs/default.nix b/pkgs/development/python-modules/gwcs/default.nix
index 53038f7dc4e2..5f9d43c78d73 100644
--- a/pkgs/development/python-modules/gwcs/default.nix
+++ b/pkgs/development/python-modules/gwcs/default.nix
@@ -7,7 +7,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   numpy,
-  pytest-astropy,
   pytestCheckHook,
   scipy,
   setuptools-scm,
@@ -41,7 +40,6 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    pytest-astropy
     pytestCheckHook
   ];
 
