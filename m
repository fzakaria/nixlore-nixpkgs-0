From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] paperless-ngx: clean up pythonRelaxDeps
Date: Sat, 23 Aug 2025 18:20:42 +0000
Message-ID: <436256.patch.d69cda222b64@nixpkgs.nixlore.dev>
In-Reply-To: <436256@nixpkgs.nixlore.dev>
References: <436256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436256/commits/d69cda222b6404c7ee78d250cdc905091693a8fb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index f191fea5795a..1fb2305a4cdd 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -168,16 +168,8 @@ python.pkgs.buildPythonApplication rec {
   ];
 
   pythonRelaxDeps = [
-    "django"
     "django-allauth"
-    "django-auditlog"
-    "django-guardian"
-    "django-multiselectfield"
-    "imap-tools"
-    "pathvalidate"
     "redis"
-    "scikit-learn"
-    "tika-client"
   ];
 
   dependencies =
