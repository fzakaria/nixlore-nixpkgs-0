From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_h2o:_2.3.0-rolling-2026-10-21_=E2=86=92_2.3.0-rolli?= =?utf-8?q?ng-2026-10-23?=
Date: Fri, 23 Oct 2026 12:23:10 +0000
Message-ID: <577831.patch.36aaf035f608@nixpkgs.nixlore.dev>
In-Reply-To: <577831@nixpkgs.nixlore.dev>
References: <577831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577831/commits/36aaf035f6089fd8862105caa9beeeaffdc6f36e
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index a3d5b54d8579..d8964453e908 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-10-21";
+  version = "2.3.0-rolling-2026-10-23";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "cee2cca61640b50ba67cbdf8ada930d436cc86cc";
-    hash = "sha256-6lRKcvB0WsZX30t/bjpG97g1u4GsbJ37RwTEbgAl6Cc=";
+    rev = "6263f6048e7144c96f7b1177d5562627739976bd";
+    hash = "sha256-eNqNQZtWhvDjma+HPuppmL3Jq+pCsVlggQEXyRPT0v8=";
   };
 
   outputs = [
