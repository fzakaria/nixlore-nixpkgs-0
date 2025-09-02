From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paperless-ngx: relax django-guardian
Date: Tue, 02 Sep 2025 14:25:09 +0000
Message-ID: <439575.patch.56f5686d9697@nixpkgs.nixlore.dev>
In-Reply-To: <439575@nixpkgs.nixlore.dev>
References: <439575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439575/commits/56f5686d9697fe538e9076e2cff407abe59de106
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index d428e0d4aac0..6f39fb7e50d2 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -168,6 +168,7 @@ python.pkgs.buildPythonApplication rec {
 
   pythonRelaxDeps = [
     "django-allauth"
+    "django-guardian"
     "filelock"
     "rapidfuzz"
     "redis"
