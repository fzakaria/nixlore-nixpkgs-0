From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pretix: unpin django-filter
Date: Sun, 04 Jan 2026 15:33:53 +0000
Message-ID: <476880.patch.0015cfcdf25d@nixpkgs.nixlore.dev>
In-Reply-To: <476880@nixpkgs.nixlore.dev>
References: <476880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476880/commits/0015cfcdf25ddab2917501425de5abf861bf1dbf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretix/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index 0a8e407c0eb8..aa2fcfd19a40 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -96,6 +96,7 @@ python.pkgs.buildPythonApplication rec {
     "css-inline"
     "django-bootstrap3"
     "django-compressor"
+    "django-filter"
     "django-formset-js-improved"
     "django-i18nfield"
     "django-localflavor"
