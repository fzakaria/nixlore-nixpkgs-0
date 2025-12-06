From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] weblate: unpin celery
Date: Sat, 06 Dec 2025 17:52:00 +0000
Message-ID: <468482.patch.37abaa02847e@nixpkgs.nixlore.dev>
In-Reply-To: <468482@nixpkgs.nixlore.dev>
References: <468482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468482/commits/37abaa02847eb14ca5d2cfa4d20112891a951625
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weblate/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index 3295df657819..862abe80beb9 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -64,6 +64,7 @@ python.pkgs.buildPythonApplication rec {
     '';
 
   pythonRelaxDeps = [
+    "celery"
     "certifi"
     "django-appconf"
   ];
