From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/4]_h2o:_2.3.0-rolling-2026-11-06_=E2=86=92_2.3.0-rolli?= =?utf-8?q?ng-2026-11-08?=
Date: Fri, 13 Nov 2026 22:23:08 +0000
Message-ID: <587865.patch.0060af279077@nixpkgs.nixlore.dev>
In-Reply-To: <587865@nixpkgs.nixlore.dev>
References: <587865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587865/commits/0060af279077dd3b83f51cef0717d1aaa0d26c56
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 82e1205b2359083914ab2c16198257b4e7ca7da5)
---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 961f5d4c6d43..e78cb8c3ac3e 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-11-06";
+  version = "2.3.0-rolling-2026-11-08";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "f35c735ebe0657235702c2b91912542052cc05db";
-    hash = "sha256-qiZvTcCblyK+1Rx4kk0BSUMsGQz1xShnfCzu2Q/jDQI=";
+    rev = "2fd73eaf1a30d4a6d2ed8089f9313e46a08c8f1e";
+    hash = "sha256-ZaVUQQPg9cIL23BDZDZSxlYYs6fatm79y27/S+cFHIg=";
   };
 
   outputs = [
