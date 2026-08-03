From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-tenants: 3.11.2 -> 3.12.0
Date: Mon, 03 Aug 2026 22:39:29 +0000
Message-ID: <548958.patch.a86872cb3311@nixpkgs.nixlore.dev>
In-Reply-To: <548958@nixpkgs.nixlore.dev>
References: <548958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548958/commits/a86872cb3311a4a8010ecb5d766cbbadd22069c7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/django-tenants/django-tenants/compare/v3.11.2...v3.12.0

Changelog: https://github.com/django-tenants/django-tenants/releases/tag/v3.12.0
---
 .../python-modules/django-tenants/default.nix            | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/django-tenants/default.nix b/pkgs/development/python-modules/django-tenants/default.nix
index 818ee54866ae..345e01ead7cd 100644
--- a/pkgs/development/python-modules/django-tenants/default.nix
+++ b/pkgs/development/python-modules/django-tenants/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pyprojectVersionPatchHook,
   setuptools,
   django,
   psycopg,
@@ -10,20 +9,16 @@
 
 buildPythonPackage rec {
   pname = "django-tenants";
-  version = "3.11.2";
+  version = "3.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-tenants";
     repo = "django-tenants";
     tag = "v${version}";
-    hash = "sha256-J7poXEHbRxhULYwFbV4tktet5wdsvd7RNHgivETy9+8=";
+    hash = "sha256-0HFkLG2GDECiaG9OKYR4V1q5oy0vzmthlKoiSM5IIFc=";
   };
 
-  nativeBuildInputs = [
-    pyprojectVersionPatchHook
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
