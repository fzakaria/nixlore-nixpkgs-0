From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.django-soft-delete: add meta.changelog
Date: Mon, 03 Nov 2025 18:18:02 +0000
Message-ID: <458179.patch.a8781c9d59ba@nixpkgs.nixlore.dev>
In-Reply-To: <458179@nixpkgs.nixlore.dev>
References: <458179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458179/commits/a8781c9d59ba5754bd3ce42f9f945befb7175dc0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-soft-delete/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/django-soft-delete/default.nix b/pkgs/development/python-modules/django-soft-delete/default.nix
index b272c563203d..c1bdd128bb0d 100644
--- a/pkgs/development/python-modules/django-soft-delete/default.nix
+++ b/pkgs/development/python-modules/django-soft-delete/default.nix
@@ -27,6 +27,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "django_softdelete" ];
 
   meta = {
+    changelog = "https://github.com/san4ezy/django_softdelete/blob/master/CHANGELOG.md";
     description = "Soft delete models, managers, queryset for Django";
     homepage = "https://github.com/san4ezy/django_softdelete";
     license = lib.licenses.mit;
