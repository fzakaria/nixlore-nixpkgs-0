From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_04/20]_h2o:_2.3.0-rolling-2026-10-07_=E2=86=92_2.3.0-rol?= =?utf-8?q?ling-2026-10-15?=
Date: Fri, 06 Nov 2026 08:12:42 +0000
Message-ID: <583911.patch.ae70c36c0738@nixpkgs.nixlore.dev>
In-Reply-To: <583911@nixpkgs.nixlore.dev>
References: <583911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583911/commits/ae70c36c07384878317fb6dea547dc5c874057ee
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5768712fe30f09658aa25d3c5dd2a3ae2c946141)
---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 2f84b016286e..a6ac71d03491 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-10-07";
+  version = "2.3.0-rolling-2026-10-15";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "d21e7cb56258bc499e16349d398198222e77c9b1";
-    hash = "sha256-AgpEp4cR9cxgSBB1kef3bk3F3uVEo+xa12RkZIxBAvs=";
+    rev = "256e83c962d8db08d18dc84eb1fcda6c639ac5ad";
+    hash = "sha256-mWXvAFhFO0mI7taMu2sy6zxJ2Dxq8w4dUIdbcNZLYYQ=";
   };
 
   outputs = [
