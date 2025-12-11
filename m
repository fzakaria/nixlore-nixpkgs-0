From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] paperless-ngx: relax drf-spectacular-sidecar version constraint
Date: Thu, 11 Dec 2025 00:10:20 +0000
Message-ID: <469753.patch.0fbd92698ec8@nixpkgs.nixlore.dev>
In-Reply-To: <469753@nixpkgs.nixlore.dev>
References: <469753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469753/commits/0fbd92698ec8f06510de0cca88d5dcdb58cf26ae
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 47dabbea41c3..03e5ec06d00c 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -169,6 +169,7 @@ python.pkgs.buildPythonApplication rec {
   pythonRelaxDeps = [
     "celery"
     "django-allauth"
+    "drf-spectacular-sidecar"
     "python-dotenv"
     "gotenberg-client"
     "redis"
