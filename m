From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python3Packages.django-oauth-toolkit: pin pytest-django
Date: Wed, 23 Sep 2026 22:15:25 +0000
Message-ID: <566339.patch.a2c8553b8ce1@nixpkgs.nixlore.dev>
In-Reply-To: <566339@nixpkgs.nixlore.dev>
References: <566339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566339/commits/a2c8553b8ce13c4a634ef38321a2fa03c7b4af39
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-oauth-toolkit/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-oauth-toolkit/default.nix b/pkgs/development/python-modules/django-oauth-toolkit/default.nix
index 51ad16e5c39b..9fb7271aef20 100644
--- a/pkgs/development/python-modules/django-oauth-toolkit/default.nix
+++ b/pkgs/development/python-modules/django-oauth-toolkit/default.nix
@@ -15,7 +15,7 @@
   django-ninja,
   djangorestframework,
   pytest-cov-stub,
-  pytest-django,
+  pytest-django_4_12,
   pytest-mock,
   pytest-xdist,
   pytestCheckHook,
@@ -51,7 +51,7 @@ buildPythonPackage (finalAttrs: {
     django-ninja
     djangorestframework
     pytest-cov-stub
-    pytest-django
+    pytest-django_4_12
     pytest-mock
     pytest-xdist
     pytestCheckHook
