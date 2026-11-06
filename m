From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_20/20]_h2o:_2.3.0-rolling-2026-11-05_=E2=86=92_2.3.0-rol?= =?utf-8?q?ling-2026-11-06?=
Date: Fri, 06 Nov 2026 08:12:58 +0000
Message-ID: <583911.patch.ccc0c9373958@nixpkgs.nixlore.dev>
In-Reply-To: <583911@nixpkgs.nixlore.dev>
References: <583911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583911/commits/ccc0c937395887461b3fc2214108c6d7bd6c5445
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 07bd64de5476371b71cb420ac8095f099ac7f062)
---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 7f516d5bafe0..961f5d4c6d43 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-11-05";
+  version = "2.3.0-rolling-2026-11-06";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "a97e867972e3147ce3d93d5c4c6f6630eb6b5f26";
-    hash = "sha256-j9oL+plahO5+ENH2v+nXABxaqQWYIFUMskqTovevlME=";
+    rev = "f35c735ebe0657235702c2b91912542052cc05db";
+    hash = "sha256-qiZvTcCblyK+1Rx4kk0BSUMsGQz1xShnfCzu2Q/jDQI=";
   };
 
   outputs = [
