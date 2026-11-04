From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django_6: 6.1.2 -> 6.1.3
Date: Wed, 04 Nov 2026 00:05:44 +0000
Message-ID: <582905.patch.1a9d5288f2c7@nixpkgs.nixlore.dev>
In-Reply-To: <582905@nixpkgs.nixlore.dev>
References: <582905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582905/commits/1a9d5288f2c74e7488b5274dcb5d4cab2b243aa0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.djangoproject.com/en/6.1/releases/6.1.3/
https://djangoproject.com/weblog/2026/nov/03/security-releases

Fixes:
CVE-2026-108147, CVE-2026-111211, CVE-2026-111362, CVE-2026-113593,
CVE-2026-113733, CVE-2026-114582
---
 pkgs/development/python-modules/django/6.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django/6.nix b/pkgs/development/python-modules/django/6.nix
index d4124c5e88f0..9fe0c69b1c00 100644
--- a/pkgs/development/python-modules/django/6.nix
+++ b/pkgs/development/python-modules/django/6.nix
@@ -42,7 +42,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django";
-  version = "6.1.2";
+  version = "6.1.3";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -51,7 +51,7 @@ buildPythonPackage (finalAttrs: {
     owner = "django";
     repo = "django";
     tag = finalAttrs.version;
-    hash = "sha256-19yg25WIOZq+SlSnP6Tl3RFMFRh93VtDXnYBEhZWbwA=";
+    hash = "sha256-e7SxRW8DtxGHNwxAfsdTd2tWqZr2d0P7mt00f+/1q34=";
   };
 
   patches = [
