From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_h2o:_2.3.0-rolling-2025-10-06_=E2=86=92_2.3.0-rolli?= =?utf-8?q?ng-2025-10-07?=
Date: Mon, 06 Oct 2025 13:56:46 +0000
Message-ID: <449146.patch.52e812cb3868@nixpkgs.nixlore.dev>
In-Reply-To: <449146@nixpkgs.nixlore.dev>
References: <449146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449146/commits/52e812cb38680d7110a2d356e8d6a8ed390d4210
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index e957b371be1e..b5328bfae272 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2025-10-06";
+  version = "2.3.0-rolling-2025-10-07";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "ea040e62db7dd5c66c9470b6554bcc7facec0d10";
-    hash = "sha256-QiPnHtqxHPe428BFbEgu4IaIQBznSIj3r9Lr+uFnY58=";
+    rev = "c58132197415a3cf285230de9c38940de48f5051";
+    hash = "sha256-B4KQ+HV71jT8ZFFnZ4W4TT0EO2kbzZEmgycsb3b/heQ=";
   };
 
   outputs = [
