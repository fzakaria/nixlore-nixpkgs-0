From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paperless-ngx: relax django-guardian dependency
Date: Thu, 23 Jul 2026 18:43:51 +0000
Message-ID: <544959.patch.07304f703557@nixpkgs.nixlore.dev>
In-Reply-To: <544959@nixpkgs.nixlore.dev>
References: <544959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544959/commits/07304f7035579a554fd6090940d17444c3dab75c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index c926b86282bf..16b687473ea1 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -114,6 +114,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "django-allauth"
     "django-auditlog"
     "django-cachalot"
+    "django-guardian"
     "drf-spectacular-sidecar"
     "python-dotenv"
     "gotenberg-client"
