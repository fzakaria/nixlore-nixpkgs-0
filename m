From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_06/20]_h2o:_2.3.0-rolling-2026-10-16_=E2=86=92_2.3.0-rol?= =?utf-8?q?ling-2026-10-17?=
Date: Fri, 06 Nov 2026 08:12:44 +0000
Message-ID: <583911.patch.4e1fc3bc89a3@nixpkgs.nixlore.dev>
In-Reply-To: <583911@nixpkgs.nixlore.dev>
References: <583911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583911/commits/4e1fc3bc89a3a423af4959bf701b8420eca9c3d4
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f1f83eb07abffdb36b291b015942ac98f9c0ee90)
---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 38054fbe6d3d..b0206d8131f1 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-10-16";
+  version = "2.3.0-rolling-2026-10-17";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "a9cb6a0b2c83a340ee47cae2b510a9abdaca4609";
-    hash = "sha256-bOCrXttIDx1OPi1bmrtmwy+3iRlxoaYV+oYN9wsVwa0=";
+    rev = "9d0c2e2786faa93c0a54095ce9a54a95379f9a97";
+    hash = "sha256-kxgdLuBAOBKkL1IX2j90V/L/OmAXU1q7ubEwqj0qbrA=";
   };
 
   outputs = [
