From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_h2o:_2.3.0-rolling-2026-11-13_=E2=86=92_2.3.0-rolli?= =?utf-8?q?ng-2026-11-14?=
Date: Thu, 19 Nov 2026 17:46:59 +0000
Message-ID: <590534.patch.2c63e0cd0db9@nixpkgs.nixlore.dev>
In-Reply-To: <590534@nixpkgs.nixlore.dev>
References: <590534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590534/commits/2c63e0cd0db92ef84aba357837872f0377aec035
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cf1797759284d8cc86975ad8f037f83dceca44af)
---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index db339cebf171..53e673cf7aa7 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-11-13";
+  version = "2.3.0-rolling-2026-11-14";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "00ce04d63b5008d0ab8dc352a8cd201e65d27f07";
-    hash = "sha256-G0AHNjQW14AIsD3FE0vwpnup+YMMbrkZbpRuqIOQ2J4=";
+    rev = "d3e43fcf00c3e6b17826b95d2d362d646185918a";
+    hash = "sha256-XUiAVTLavgv7uJef9c/zYUzG9DzNdTD4epmaTdF1FPs=";
   };
 
   outputs = [
