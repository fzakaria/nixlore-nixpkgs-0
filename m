From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.django-guardian: 3.3.3 -> 3.4.1
Date: Thu, 10 Sep 2026 13:13:01 +0000
Message-ID: <561911.patch.e062105cd4ec@nixpkgs.nixlore.dev>
In-Reply-To: <561911@nixpkgs.nixlore.dev>
References: <561911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561911/commits/e062105cd4ecdf1f40c38d2ac807a44f82737c3f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/django-guardian/django-guardian/compare/3.3.3...3.4.1

Changelog: https://github.com/django-guardian/django-guardian/releases/tag/3.4.1
---
 pkgs/development/python-modules/django-guardian/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-guardian/default.nix b/pkgs/development/python-modules/django-guardian/default.nix
index 3103f6f116a1..d9cb014a873d 100644
--- a/pkgs/development/python-modules/django-guardian/default.nix
+++ b/pkgs/development/python-modules/django-guardian/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django-guardian";
-  version = "3.3.3";
+  version = "3.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-guardian";
     repo = "django-guardian";
     tag = finalAttrs.version;
-    hash = "sha256-0zUdcDeJ40AuYSzhjy3/htU43cy6T54rZOj2zFo6J+8=";
+    hash = "sha256-ogvmdU0h6yOnfczcseqbajQhrtS+iZdwRBonZHKD4Zs=";
   };
 
   build-system = [ setuptools ];
