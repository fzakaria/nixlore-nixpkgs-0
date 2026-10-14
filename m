From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] paperless-ngx: unpin python-ipware
Date: Wed, 14 Oct 2026 20:54:50 +0000
Message-ID: <574142.patch.47370d2fc20c@nixpkgs.nixlore.dev>
In-Reply-To: <574142@nixpkgs.nixlore.dev>
References: <574142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574142/commits/47370d2fc20c2cc7453dcca0199a55bed9a40aac
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index e71a5c48f2a2..c6e7f8fde58b 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -84,6 +84,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "django-allauth"
+    "python-ipware"
     "redis"
     "regex"
     "turbohtml"
