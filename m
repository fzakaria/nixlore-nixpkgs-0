From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/6]_h2o:_2.3.0-rolling-2026-11-01_=E2=86=92_2.3.0-rolli?= =?utf-8?q?ng-2026-11-02?=
Date: Thu, 29 Oct 2026 02:46:41 +0000
Message-ID: <580353.patch.e59c8f3a024d@nixpkgs.nixlore.dev>
In-Reply-To: <580353@nixpkgs.nixlore.dev>
References: <580353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580353/commits/e59c8f3a024dd076121e72d8a77a8e00e88f357d
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 984c3bc97616..7dc3dfe99f2c 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-11-01";
+  version = "2.3.0-rolling-2026-11-02";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "0d22c901981c6adefebf483673eef64da968df3e";
-    hash = "sha256-BPmbkt6C5XGDXDDAbqxF56SWjIjyjGB16S7glTBeQWE=";
+    rev = "7bbb3e39bf03027344f36b4650e5383c3b6b1014";
+    hash = "sha256-Fiz02pGnbG6PAT3VL+1BuxqsUqrXnW6NKxiWmKBeufM=";
   };
 
   outputs = [
