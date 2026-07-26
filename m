From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pretix: relax django-scopes constraint
Date: Sun, 26 Jul 2026 01:16:06 +0000
Message-ID: <545815.patch.9bfd02c8c476@nixpkgs.nixlore.dev>
In-Reply-To: <545815@nixpkgs.nixlore.dev>
References: <545815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545815/commits/9bfd02c8c4764b92df8eff693cab49a070e31947
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretix/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index b16dc8903405..911a2a4c96c8 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -208,6 +208,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "django-i18nfield"
     "django-localflavor"
     "django-phonenumber-field"
+    "django-scopes"
     "dnspython"
     "drf_ujson2"
     "importlib_metadata"
