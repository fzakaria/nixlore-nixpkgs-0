From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.djangorestframework: 3.18.1 -> 3.18.3
Date: Wed, 14 Oct 2026 19:51:09 +0000
Message-ID: <574121.patch.511964122e79@nixpkgs.nixlore.dev>
In-Reply-To: <574121@nixpkgs.nixlore.dev>
References: <574121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574121/commits/511964122e795e3adc154125dfb0391845af007c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/encode/django-rest-framework/compare/3.18.1...3.18.3

Changelog: https://github.com/encode/django-rest-framework/releases/tag/3.18.2
           https://github.com/encode/django-rest-framework/releases/tag/3.18.3
---
 .../python-modules/djangorestframework/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/djangorestframework/default.nix b/pkgs/development/python-modules/djangorestframework/default.nix
index 1fb8bfbccb91..058f1275e820 100644
--- a/pkgs/development/python-modules/djangorestframework/default.nix
+++ b/pkgs/development/python-modules/djangorestframework/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "djangorestframework";
-  version = "3.18.1";
+  version = "3.18.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "encode";
     repo = "django-rest-framework";
     tag = finalAttrs.version;
-    hash = "sha256-ZOzGJOIyN6X7NxplIDUeII87IlsXViNLPeW7f4/vIfY=";
+    hash = "sha256-D3A9fUBc8QhkAA8GyECifQh/VJa1Jxwx3W0usA3RoD4=";
   };
 
   build-system = [ setuptools ];
