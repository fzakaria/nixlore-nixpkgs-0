From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.django_6_0: 6.0.8 -> 6.0.9
Date: Tue, 06 Oct 2026 17:52:42 +0000
Message-ID: <570957.patch.489362996c76@nixpkgs.nixlore.dev>
In-Reply-To: <570957@nixpkgs.nixlore.dev>
References: <570957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570957/commits/489362996c76401e38fe08a8b9e99283e33e15fc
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
