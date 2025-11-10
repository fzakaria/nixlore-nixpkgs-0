From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pretix: unpin django-compressor
Date: Mon, 10 Nov 2025 16:47:08 +0000
Message-ID: <460400.patch.8cfaccec273d@nixpkgs.nixlore.dev>
In-Reply-To: <460400@nixpkgs.nixlore.dev>
References: <460400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460400/commits/8cfaccec273d450cc92598eb92e71350b6cbaed7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretix/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index 715167c9f029..73ff0002ac9a 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -85,6 +85,7 @@ python.pkgs.buildPythonApplication rec {
     "celery"
     "css-inline"
     "django-bootstrap3"
+    "django-compressor"
     "django-formset-js-improved"
     "django-i18nfield"
     "django-localflavor"
