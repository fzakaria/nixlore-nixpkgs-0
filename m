From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pretix: relax django-countries constraint
Date: Thu, 24 Sep 2026 21:31:24 +0000
Message-ID: <566654.patch.0a4d81c99eae@nixpkgs.nixlore.dev>
In-Reply-To: <566654@nixpkgs.nixlore.dev>
References: <566654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566654/commits/0a4d81c99eae701e87d102d0a5e27fa3c8ec5ad8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretix/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index 7c72958dee31..117a5e877b7c 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -208,6 +208,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "cryptography"
     "django-bootstrap3"
     "django-compressor"
+    "django-countries"
     "django-filter"
     "django-formset-js-improved"
     "django-i18nfield"
