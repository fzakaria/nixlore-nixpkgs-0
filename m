From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/50] python3Packages.django-tinymce: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 21:40:13 +0000
Message-ID: <492257.patch.2028cd8b3804@nixpkgs.nixlore.dev>
In-Reply-To: <492257@nixpkgs.nixlore.dev>
References: <492257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492257/commits/2028cd8b38046f4bab9bee354c7a52ec23d5c12e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-tinymce/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-tinymce/default.nix b/pkgs/development/python-modules/django-tinymce/default.nix
index 82d7e0b06374..9e66148afb6b 100644
--- a/pkgs/development/python-modules/django-tinymce/default.nix
+++ b/pkgs/development/python-modules/django-tinymce/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
 
   dependencies = [ django ];
 
-  DJANGO_SETTINGS_MODULE = "tests.settings";
+  env.DJANGO_SETTINGS_MODULE = "tests.settings";
 
   checkInputs = [
     pytest-django
