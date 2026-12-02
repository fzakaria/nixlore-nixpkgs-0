From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.django_6: 6.1.3 -> 6.1.4
Date: Wed, 02 Dec 2026 16:32:38 +0000
Message-ID: <596700.patch.4810861035d7@nixpkgs.nixlore.dev>
In-Reply-To: <596700@nixpkgs.nixlore.dev>
References: <596700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596700/commits/4810861035d7cc9c7ead275b567fecf6f6ffe823
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.djangoproject.com/en/6.1/releases/6.1.4/
https://www.djangoproject.com/weblog/2026/dec/02/security-releases/

Fixes:
CVE-2026-115868, CVE-2026-125673, CVE-2026-119642, CVE-2026-127929,
CVE-2026-132809, CVE-2026-132092

(cherry picked from commit 082dff6af47eecf6c2569d4975d8fc74f674fcc8)
---
 pkgs/development/python-modules/django/6.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django/6.nix b/pkgs/development/python-modules/django/6.nix
index 9fe0c69b1c00..f130d354e559 100644
--- a/pkgs/development/python-modules/django/6.nix
+++ b/pkgs/development/python-modules/django/6.nix
@@ -42,7 +42,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django";
-  version = "6.1.3";
+  version = "6.1.4";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -51,7 +51,7 @@ buildPythonPackage (finalAttrs: {
     owner = "django";
     repo = "django";
     tag = finalAttrs.version;
-    hash = "sha256-e7SxRW8DtxGHNwxAfsdTd2tWqZr2d0P7mt00f+/1q34=";
+    hash = "sha256-5CUBQUVxZdvG8LwvVnvaLdPD5ZAXN8yJn3dtN+VJWMs=";
   };
 
   patches = [
