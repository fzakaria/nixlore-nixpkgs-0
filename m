From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.django_6_0: 6.0.10 -> 6.0.11
Date: Wed, 02 Dec 2026 16:32:39 +0000
Message-ID: <596700.patch.5f28785af62d@nixpkgs.nixlore.dev>
In-Reply-To: <596700@nixpkgs.nixlore.dev>
References: <596700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596700/commits/5f28785af62dbd705a04b65b3b857c38a4000b2c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.djangoproject.com/en/6.0/releases/6.0.11/
https://www.djangoproject.com/weblog/2026/dec/02/security-releases/

Fixes:
CVE-2026-115868, CVE-2026-125673, CVE-2026-119642, CVE-2026-127929,
CVE-2026-132809, CVE-2026-132092

(cherry picked from commit d2c768e92686101cc7fbb158aacf0edf308c2b93)
---
 pkgs/development/python-modules/django/6_0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django/6_0.nix b/pkgs/development/python-modules/django/6_0.nix
index eab4e0d3d793..e161f50f0733 100644
--- a/pkgs/development/python-modules/django/6_0.nix
+++ b/pkgs/development/python-modules/django/6_0.nix
@@ -42,7 +42,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django";
-  version = "6.0.10";
+  version = "6.0.11";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -51,7 +51,7 @@ buildPythonPackage (finalAttrs: {
     owner = "django";
     repo = "django";
     tag = finalAttrs.version;
-    hash = "sha256-U/nJDtQWu7jsS3QPBTGZmcY4DxCjLIPZUsDnqZqzxfk=";
+    hash = "sha256-7SGOSuujIufsbQzYcRE4A5d8xc+VPKELzBzgJLmAW2s=";
   };
 
   patches = [
