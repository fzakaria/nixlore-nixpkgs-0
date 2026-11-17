From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperless-ngx: 3.4.2 -> 3.5.0
Date: Tue, 17 Nov 2026 14:40:43 +0000
Message-ID: <589541.patch.286a83144624@nixpkgs.nixlore.dev>
In-Reply-To: <589541@nixpkgs.nixlore.dev>
References: <589541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589541/commits/286a83144624636a88af1e8caf8561f105236b53
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/paperless-ngx/paperless-ngx/compare/v3.4.2...v3.5.0

Changelog: https://github.com/paperless-ngx/paperless-ngx/releases/tag/v3.5.0
---
 pkgs/by-name/pa/paperless-ngx/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 32a64513f941..406910a15a36 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -59,14 +59,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "paperless-ngx";
-  version = "3.4.2";
+  version = "3.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "paperless-ngx";
     repo = "paperless-ngx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ODKumKcCaV2aljZhgdAQcWqw8qoG8uqaaP55gQ6Dfzw=";
+    hash = "sha256-Kde7tDWs2W1M3VD0/pHu/0vPraSODvpplLj8PVWAJug=";
   };
 
   postPatch = ''
@@ -117,7 +117,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       django-multiselectfield
       django-rich
       django-soft-delete
-      django-treenode
       djangorestframework
       drf-spectacular
       drf-spectacular-sidecar
