From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django_6_0: 6.0.9 -> 6.0.10
Date: Wed, 04 Nov 2026 10:11:13 +0000
Message-ID: <583129.patch.cdceb554df2d@nixpkgs.nixlore.dev>
In-Reply-To: <583129@nixpkgs.nixlore.dev>
References: <583129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583129/commits/cdceb554df2dff10c05b5c4f018e2ad513a1cfbd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.djangoproject.com/en/6.0/releases/6.0.10/
https://djangoproject.com/weblog/2026/nov/03/security-releases

Fixes:
CVE-2026-108147, CVE-2026-111211, CVE-2026-111362, CVE-2026-113593,
CVE-2026-113733, CVE-2026-114582

(cherry picked from commit c392b9b14db54c85e49d92a0cf47650c4f7c1e6e)
---
 pkgs/development/python-modules/django/6.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django/6.nix b/pkgs/development/python-modules/django/6.nix
index 5dde911d0d60..eb48e7ad7ec5 100644
--- a/pkgs/development/python-modules/django/6.nix
+++ b/pkgs/development/python-modules/django/6.nix
@@ -42,7 +42,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django";
-  version = "6.0.9";
+  version = "6.0.10";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -51,7 +51,7 @@ buildPythonPackage (finalAttrs: {
     owner = "django";
     repo = "django";
     tag = finalAttrs.version;
-    hash = "sha256-rDa+er1XjE6RuHPtGC4lHKjAhm+brL/S7WmU9yJYXjY=";
+    hash = "sha256-U/nJDtQWu7jsS3QPBTGZmcY4DxCjLIPZUsDnqZqzxfk=";
   };
 
   patches = [
