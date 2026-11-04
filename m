From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.django-guardian: 3.5.0 -> 3.5.2
Date: Wed, 04 Nov 2026 16:48:53 +0000
Message-ID: <583231.patch.35ff9646f2f9@nixpkgs.nixlore.dev>
In-Reply-To: <583231@nixpkgs.nixlore.dev>
References: <583231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583231/commits/35ff9646f2f9f21d20e5f339413ecac933edc6c3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/django-guardian/django-guardian/compare/3.5.0...3.5.2

Changelog: https://github.com/django-guardian/django-guardian/releases/tag/3.5.2
---
 pkgs/development/python-modules/django-guardian/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-guardian/default.nix b/pkgs/development/python-modules/django-guardian/default.nix
index f94b38ccb680..ec6fd4c3a996 100644
--- a/pkgs/development/python-modules/django-guardian/default.nix
+++ b/pkgs/development/python-modules/django-guardian/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django-guardian";
-  version = "3.5.0";
+  version = "3.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-guardian";
     repo = "django-guardian";
     tag = finalAttrs.version;
-    hash = "sha256-viqICF6zfJxAj1jEYtBXCR2NbUR26Q8SeKVFTMVzisQ=";
+    hash = "sha256-0LNBKprgeTIwb+PqiQwXCvESAYRZCxK9cYWmPCgvktk=";
   };
 
   build-system = [ setuptools ];
