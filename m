From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/4]_h2o:_2.3.0-rolling-2026-11-11_=E2=86=92_2.3.0-rolli?= =?utf-8?q?ng-2026-11-13?=
Date: Sun, 08 Nov 2026 12:22:59 +0000
Message-ID: <584930.patch.5da23ceeac3d@nixpkgs.nixlore.dev>
In-Reply-To: <584930@nixpkgs.nixlore.dev>
References: <584930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584930/commits/5da23ceeac3d3950c08cd0bd45839e52e9c88d46
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 9ae51f8512dd..db339cebf171 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-11-11";
+  version = "2.3.0-rolling-2026-11-13";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "d19f742b00a4bb71207524f2eed99464854d24cd";
-    hash = "sha256-0aY4egFQrKriSDhe9MUePumngL1vPPv8eS3On2YwTrE=";
+    rev = "00ce04d63b5008d0ab8dc352a8cd201e65d27f07";
+    hash = "sha256-G0AHNjQW14AIsD3FE0vwpnup+YMMbrkZbpRuqIOQ2J4=";
   };
 
   outputs = [
