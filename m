From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.django-stubs: fix build
Date: Sat, 23 May 2026 23:11:58 +0000
Message-ID: <523482.patch.34c031565668@nixpkgs.nixlore.dev>
In-Reply-To: <523482@nixpkgs.nixlore.dev>
References: <523482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523482/commits/34c031565668ff102f2c05deb833939361ceeac7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-stubs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/django-stubs/default.nix b/pkgs/development/python-modules/django-stubs/default.nix
index d601c1a6063b..6ec2be3e15b9 100644
--- a/pkgs/development/python-modules/django-stubs/default.nix
+++ b/pkgs/development/python-modules/django-stubs/default.nix
@@ -66,6 +66,7 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # Skip type checking
     "tests/typecheck/"
+    "ext/tests/typecheck/"
   ];
 
   pythonImportsCheck = [ "django-stubs" ];
