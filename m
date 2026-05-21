From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xandikos: 0.3.4 -> 0.4.0
Date: Thu, 21 May 2026 16:31:24 +0000
Message-ID: <522712.patch.8d7914b232b4@nixpkgs.nixlore.dev>
In-Reply-To: <522712@nixpkgs.nixlore.dev>
References: <522712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522712/commits/8d7914b232b4d44dda546f54124534236a40a1c3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jelmer/xandikos/compare/v0.3.4...v0.4.0

Changelog: https://github.com/jelmer/xandikos/blob/v0.4.0/NEWS
---
 pkgs/by-name/xa/xandikos/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xa/xandikos/package.nix b/pkgs/by-name/xa/xandikos/package.nix
index 4343f0acf839..d04f54d121cc 100644
--- a/pkgs/by-name/xa/xandikos/package.nix
+++ b/pkgs/by-name/xa/xandikos/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "xandikos";
-  version = "0.3.4";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jelmer";
     repo = "xandikos";
     tag = "v${version}";
-    hash = "sha256-udKhJUsWFcyapEzYJOoujpq/VioFLGCCKq5WAlXsHnU=";
+    hash = "sha256-lVxbqgxBhHJHxG3QozX9xvCZAOPSa85ATSE88i3zayA=";
   };
 
   build-system = with python3Packages; [
@@ -24,12 +24,12 @@ python3Packages.buildPythonApplication rec {
   dependencies = with python3Packages; [
     aiohttp
     aiohttp-openmetrics
+    aiosmtpd
     dulwich
     defusedxml
     icalendar
     jinja2
     multidict
-    pytz
     vobject
   ];
 
