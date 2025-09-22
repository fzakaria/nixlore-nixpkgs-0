From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_h2o:_2.3.0-rolling-2025-09-20_=E2=86=92_2.3.0-rolli?= =?utf-8?q?ng-2025-09-22?=
Date: Mon, 22 Sep 2025 11:46:01 +0000
Message-ID: <445205.patch.a72101810adf@nixpkgs.nixlore.dev>
In-Reply-To: <445205@nixpkgs.nixlore.dev>
References: <445205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445205/commits/a72101810adf611ec8a6eb9620ee14ed9a442f0d
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 2df272959a36..ef743bf004bf 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2025-09-20";
+  version = "2.3.0-rolling-2025-09-22";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "c3930f0fd75cc1f232b9298592d88b35b648e999";
-    hash = "sha256-pSWEPXhXTe+El1OwcJFzqHosqrCkKxVs38TeiI/3kRI=";
+    rev = "25d54ea570ace2a3af68202b931501b25e268142";
+    hash = "sha256-4CFiXuThqB5o/DOmnhvsUxtf8AFGKNgdkWs7rEMMSCw=";
   };
 
   outputs = [
