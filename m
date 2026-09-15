From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] netbox: 4.7.0 -> 4.7.1
Date: Tue, 15 Sep 2026 07:16:15 +0000
Message-ID: <563496.patch.9a084098065b@nixpkgs.nixlore.dev>
In-Reply-To: <563496@nixpkgs.nixlore.dev>
References: <563496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563496/commits/9a084098065be1553f60c5de31365a86e553dd89
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove django-graphiql-debug-toolbar from dependencies,
as it was removed from base_requirements.txt upstream.
---
 pkgs/by-name/ne/netbox/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/package.nix b/pkgs/by-name/ne/netbox/package.nix
index 24539cd138a0..8239843cd53c 100644
--- a/pkgs/by-name/ne/netbox/package.nix
+++ b/pkgs/by-name/ne/netbox/package.nix
@@ -20,14 +20,14 @@ py.pkgs.buildPythonApplication (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox";
-  version = "4.7.0";
+  version = "4.7.1";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "netbox-community";
     repo = "netbox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u6gS/k2WJuziuENIF4DbepvOKFNN6kxAIyX22J9xP7Q=";
+    hash = "sha256-6IJrDD+1yBv15cbJwZOLkwiAlGZH2zRC+a/CG79C10Y=";
   };
 
   patches = [
@@ -43,7 +43,6 @@ py.pkgs.buildPythonApplication (finalAttrs: {
         django-cors-headers
         django-debug-toolbar
         django-filter
-        django-graphiql-debug-toolbar
         django-htmx
         django-mptt
         django-pgware
