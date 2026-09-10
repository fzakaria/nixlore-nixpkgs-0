From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paperless-ngx: relax django-guardian dependency
Date: Thu, 10 Sep 2026 13:13:02 +0000
Message-ID: <561911.patch.0c7b00b29ab8@nixpkgs.nixlore.dev>
In-Reply-To: <561911@nixpkgs.nixlore.dev>
References: <561911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561911/commits/0c7b00b29ab89e97e4b4b7fb5fa0ea74ffb474d9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index c7c61af3083a..223df523b19a 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -95,6 +95,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "django-allauth"
+    "django-guardian"
     "django-filter"
     "drf-spectacular-sidecar"
     "redis"
