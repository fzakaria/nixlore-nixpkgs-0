From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django_6_0: 6.0.9 -> 6.0.10
Date: Tue, 03 Nov 2026 23:42:45 +0000
Message-ID: <582891.patch.c392b9b14db5@nixpkgs.nixlore.dev>
In-Reply-To: <582891@nixpkgs.nixlore.dev>
References: <582891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582891/commits/c392b9b14db54c85e49d92a0cf47650c4f7c1e6e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.djangoproject.com/en/6.0/releases/6.0.10/
https://djangoproject.com/weblog/2026/nov/03/security-releases

Fixes:
CVE-2026-108147, CVE-2026-111211, CVE-2026-111362, CVE-2026-113593,
CVE-2026-113733, CVE-2026-114582
---
 pkgs/development/python-modules/django/6_0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django/6_0.nix b/pkgs/development/python-modules/django/6_0.nix
index 560cbf5d0674..eab4e0d3d793 100644
--- a/pkgs/development/python-modules/django/6_0.nix
+++ b/pkgs/development/python-modules/django/6_0.nix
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
