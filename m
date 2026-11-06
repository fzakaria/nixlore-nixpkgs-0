From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_03/20]_h2o:_2.3.0-rolling-2026-10-06_=E2=86=92_2.3.0-rol?= =?utf-8?q?ling-2026-10-07?=
Date: Fri, 06 Nov 2026 08:12:41 +0000
Message-ID: <583911.patch.b1044eb0b451@nixpkgs.nixlore.dev>
In-Reply-To: <583911@nixpkgs.nixlore.dev>
References: <583911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583911/commits/b1044eb0b4519e6e1232439e590048b136ce680e
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 87c41d9d93af265c63f8e6482141479160bc9233)
---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index ae900397fdde..2f84b016286e 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-10-06";
+  version = "2.3.0-rolling-2026-10-07";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "5da50541a4b6a038c9cea493f740747cf964f4a8";
-    hash = "sha256-Q88001f+4rllWCab+WSHQ+a8yzS/7bUxf3iw7PFWcGE=";
+    rev = "d21e7cb56258bc499e16349d398198222e77c9b1";
+    hash = "sha256-AgpEp4cR9cxgSBB1kef3bk3F3uVEo+xa12RkZIxBAvs=";
   };
 
   outputs = [
