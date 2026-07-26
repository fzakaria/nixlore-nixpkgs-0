From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pretalx: relax django-scopes constraint
Date: Sun, 26 Jul 2026 01:16:05 +0000
Message-ID: <545815.patch.3b3321f818cb@nixpkgs.nixlore.dev>
In-Reply-To: <545815@nixpkgs.nixlore.dev>
References: <545815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545815/commits/3b3321f818cb2f0bc0c3342e37c11530cffc5656
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretalx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
index 443cf72da880..58b4c584f053 100644
--- a/pkgs/by-name/pr/pretalx/package.nix
+++ b/pkgs/by-name/pr/pretalx/package.nix
@@ -72,6 +72,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     "django-formset-js-improved"
     "django-formtools"
     "django-i18nfield"
+    "django-scopes"
     "djangorestframework"
     "markdown"
     "pillow"
