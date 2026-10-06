From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/7]_h2o:_2.3.0-rolling-2026-10-16_=E2=86=92_2.3.0-rolli?= =?utf-8?q?ng-2026-10-17?=
Date: Tue, 06 Oct 2026 18:28:32 +0000
Message-ID: <570963.patch.f1f83eb07abf@nixpkgs.nixlore.dev>
In-Reply-To: <570963@nixpkgs.nixlore.dev>
References: <570963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570963/commits/f1f83eb07abffdb36b291b015942ac98f9c0ee90
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
