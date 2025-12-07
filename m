From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperless-ngx: unpin all dependencies
Date: Sun, 07 Dec 2025 00:45:20 +0000
Message-ID: <468577.patch.cd502ca5fda0@nixpkgs.nixlore.dev>
In-Reply-To: <468577@nixpkgs.nixlore.dev>
References: <468577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468577/commits/cd502ca5fda0cd8cae01c5f779a698ca7872bc4e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 47dabbea41c3..2f43e76f2239 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -166,15 +166,7 @@ python.pkgs.buildPythonApplication rec {
     xorg.lndir
   ];
 
-  pythonRelaxDeps = [
-    "celery"
-    "django-allauth"
-    "python-dotenv"
-    "gotenberg-client"
-    "redis"
-    # requested by maintainer
-    "ocrmypdf"
-  ];
+  pythonRelaxDeps = true;
 
   dependencies =
     with python.pkgs;
