From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paperless-ngx: unpin django-cachalot
Date: Mon, 02 Feb 2026 13:40:59 +0000
Message-ID: <486287.patch.8e87f5d656aa@nixpkgs.nixlore.dev>
In-Reply-To: <486287@nixpkgs.nixlore.dev>
References: <486287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486287/commits/8e87f5d656aa0dc2907959c69a65828b7bcc31d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index b10e93e142a9..de52df929797 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -174,6 +174,7 @@ python.pkgs.buildPythonApplication rec {
     "celery"
     "django-allauth"
     "django-auditlog"
+    "django-cachalot"
     "drf-spectacular-sidecar"
     "python-dotenv"
     "gotenberg-client"
