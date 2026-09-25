From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-test-migrations: 1.6.0 -> 1.7.0
Date: Fri, 25 Sep 2026 15:38:49 +0000
Message-ID: <566892.patch.2f4bb06543e2@nixpkgs.nixlore.dev>
In-Reply-To: <566892@nixpkgs.nixlore.dev>
References: <566892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566892/commits/2f4bb06543e2489d0c57eb28b98a3a3d54981153
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-test-migrations/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/django-test-migrations/default.nix b/pkgs/development/python-modules/django-test-migrations/default.nix
index 225b7ed5fdb0..29e3ab495a75 100644
--- a/pkgs/development/python-modules/django-test-migrations/default.nix
+++ b/pkgs/development/python-modules/django-test-migrations/default.nix
@@ -6,9 +6,6 @@
   # build-system
   poetry-core,
 
-  # dependencies
-  typing-extensions,
-
   # tests
   pytest-cov-stub,
   pytest-django,
@@ -19,24 +16,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django-test-migrations";
-  version = "1.6.0";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wemake-services";
     repo = "django-test-migrations";
     tag = finalAttrs.version;
-    hash = "sha256-xct4gtppdzNmmaEs0R37bWoXe92CI9WsRs4adkNKDBE=";
+    hash = "sha256-eCG+1iUx9V38qQjNla0azmOJbB/Gl/x4yQ6Z+9M0YKo=";
   };
 
   build-system = [
     poetry-core
   ];
 
-  dependencies = [
-    typing-extensions
-  ];
-
   preCheck = ''
     export DJANGO_DATABASE_NAME=test_db
   '';
