From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paperless-ngx: unpin ocrmypdf
Date: Fri, 12 Sep 2025 12:55:29 +0000
Message-ID: <442364.patch.85d5dc66081d@nixpkgs.nixlore.dev>
In-Reply-To: <442364@nixpkgs.nixlore.dev>
References: <442364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442364/commits/85d5dc66081df1862ea8cc91f045d2382a20afcf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index d428e0d4aac0..38a4ccf41d43 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -169,6 +169,7 @@ python.pkgs.buildPythonApplication rec {
   pythonRelaxDeps = [
     "django-allauth"
     "filelock"
+    "ocrmypdf"
     "rapidfuzz"
     "redis"
   ];
