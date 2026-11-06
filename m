From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_05/20]_h2o:_2.3.0-rolling-2026-10-15_=E2=86=92_2.3.0-rol?= =?utf-8?q?ling-2026-10-16?=
Date: Fri, 06 Nov 2026 08:12:43 +0000
Message-ID: <583911.patch.2a69692760bc@nixpkgs.nixlore.dev>
In-Reply-To: <583911@nixpkgs.nixlore.dev>
References: <583911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583911/commits/2a69692760bc261df0c2ad55fe568232c5fffced
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eb5453f7a37abec595720e64e5bbc8089abd3645)
---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index a6ac71d03491..38054fbe6d3d 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-10-15";
+  version = "2.3.0-rolling-2026-10-16";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "256e83c962d8db08d18dc84eb1fcda6c639ac5ad";
-    hash = "sha256-mWXvAFhFO0mI7taMu2sy6zxJ2Dxq8w4dUIdbcNZLYYQ=";
+    rev = "a9cb6a0b2c83a340ee47cae2b510a9abdaca4609";
+    hash = "sha256-bOCrXttIDx1OPi1bmrtmwy+3iRlxoaYV+oYN9wsVwa0=";
   };
 
   outputs = [
