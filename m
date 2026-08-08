From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] python3Packages.django-guardian: 3.3.3 -> 3.5.0
Date: Sat, 08 Aug 2026 22:40:10 +0000
Message-ID: <550626.patch.c34b588fd564@nixpkgs.nixlore.dev>
In-Reply-To: <550626@nixpkgs.nixlore.dev>
References: <550626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550626/commits/c34b588fd5648ff6999235543d102de476a087fd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrade past 3.4.0 required to for Django 6.1.

https://github.com/django-guardian/django-guardian/releases/tag/3.3.4
https://github.com/django-guardian/django-guardian/releases/tag/3.4.0
https://github.com/django-guardian/django-guardian/releases/tag/3.4.1
https://github.com/django-guardian/django-guardian/releases/tag/3.5.0
---
 pkgs/development/python-modules/django-guardian/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-guardian/default.nix b/pkgs/development/python-modules/django-guardian/default.nix
index 3103f6f116a1..f94b38ccb680 100644
--- a/pkgs/development/python-modules/django-guardian/default.nix
+++ b/pkgs/development/python-modules/django-guardian/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django-guardian";
-  version = "3.3.3";
+  version = "3.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-guardian";
     repo = "django-guardian";
     tag = finalAttrs.version;
-    hash = "sha256-0zUdcDeJ40AuYSzhjy3/htU43cy6T54rZOj2zFo6J+8=";
+    hash = "sha256-viqICF6zfJxAj1jEYtBXCR2NbUR26Q8SeKVFTMVzisQ=";
   };
 
   build-system = [ setuptools ];
