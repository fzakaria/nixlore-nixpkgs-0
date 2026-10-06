From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django_6_0: 6.0.8 -> 6.0.9
Date: Tue, 06 Oct 2026 20:59:31 +0000
Message-ID: <571050.patch.acb1955fe792@nixpkgs.nixlore.dev>
In-Reply-To: <571050@nixpkgs.nixlore.dev>
References: <571050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571050/commits/acb1955fe792bd62508ede8aa62cbe8808a66566
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.djangoproject.com/en/6.0/releases/6.0.9/
---
 pkgs/development/python-modules/django/6_0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django/6_0.nix b/pkgs/development/python-modules/django/6_0.nix
index 58cd89174997..560cbf5d0674 100644
--- a/pkgs/development/python-modules/django/6_0.nix
+++ b/pkgs/development/python-modules/django/6_0.nix
@@ -42,7 +42,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django";
-  version = "6.0.8";
+  version = "6.0.9";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -51,7 +51,7 @@ buildPythonPackage (finalAttrs: {
     owner = "django";
     repo = "django";
     tag = finalAttrs.version;
-    hash = "sha256-hQQMKa8YirrTAoCrW1nn3RqRXv0szLgeSOjeKxBfiSo=";
+    hash = "sha256-rDa+er1XjE6RuHPtGC4lHKjAhm+brL/S7WmU9yJYXjY=";
   };
 
   patches = [
