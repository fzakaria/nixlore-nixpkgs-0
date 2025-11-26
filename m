From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paperless-ngx: unpin gotenberg-client
Date: Wed, 26 Nov 2025 10:54:46 +0000
Message-ID: <465222.patch.c18aad15a8fe@nixpkgs.nixlore.dev>
In-Reply-To: <465222@nixpkgs.nixlore.dev>
References: <465222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465222/commits/c18aad15a8fe3d266e7fa97eef824e1de3b072b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 26151ee97a9b..8bc65008c2e7 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -169,6 +169,7 @@ python.pkgs.buildPythonApplication rec {
   pythonRelaxDeps = [
     "django-allauth"
     "python-dotenv"
+    "gotenberg-client"
     "redis"
     # requested by maintainer
     "ocrmypdf"
