From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/50] python3Packages.django-ckeditor: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 21:40:10 +0000
Message-ID: <492257.patch.96f9f6893c91@nixpkgs.nixlore.dev>
In-Reply-To: <492257@nixpkgs.nixlore.dev>
References: <492257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492257/commits/96f9f6893c917592eaa1e107371e9a20a6f1b1dc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-ckeditor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-ckeditor/default.nix b/pkgs/development/python-modules/django-ckeditor/default.nix
index 1c05c28ba54d..d33dae8bcff6 100644
--- a/pkgs/development/python-modules/django-ckeditor/default.nix
+++ b/pkgs/development/python-modules/django-ckeditor/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     pillow
   ];
 
-  DJANGO_SETTINGS_MODULE = "ckeditor_demo.settings";
+  env.DJANGO_SETTINGS_MODULE = "ckeditor_demo.settings";
 
   checkInputs = [
     django-extensions
