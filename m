From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperless-ngx: unpin rapidfuzz version
Date: Thu, 28 Aug 2025 09:54:49 +0000
Message-ID: <437861.patch.f24637f047b1@nixpkgs.nixlore.dev>
In-Reply-To: <437861@nixpkgs.nixlore.dev>
References: <437861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437861/commits/f24637f047b1f5f1a31bba17c501531968d7a9db
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken in #437560
---
 pkgs/by-name/pa/paperless-ngx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 80143f6e9599..3d3c8a0afdd1 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -169,6 +169,7 @@ python.pkgs.buildPythonApplication rec {
 
   pythonRelaxDeps = [
     "django-allauth"
+    "rapidfuzz"
     "redis"
   ];
 
