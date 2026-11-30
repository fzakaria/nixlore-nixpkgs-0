From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_nixtamal:_3.1.0_=E2=86=92_3.2.0?=
Date: Mon, 30 Nov 2026 07:07:52 +0000
Message-ID: <595426.patch.c84cce1c9410@nixpkgs.nixlore.dev>
In-Reply-To: <595426@nixpkgs.nixlore.dev>
References: <595426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595426/commits/c84cce1c94106dc8630f4cbe365122145564fd6d
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixtamal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixtamal/package.nix b/pkgs/by-name/ni/nixtamal/package.nix
index 6cde08d45044..e9def4fca6cb 100644
--- a/pkgs/by-name/ni/nixtamal/package.nix
+++ b/pkgs/by-name/ni/nixtamal/package.nix
@@ -34,7 +34,7 @@ let
 in
 ocPkgs.buildDunePackage (finalAttrs: {
   pname = "nixtamal";
-  version = "3.1.0";
+  version = "3.2.0";
   release_year = 2026;
 
   minimalOCamlVersion = "5.4";
@@ -43,7 +43,7 @@ ocPkgs.buildDunePackage (finalAttrs: {
     url = "https://darcs.toastal.in.th/nixtamal/stable/";
     mirrors = [ "https://smeder.ee/~toastal/nixtamal.darcs" ];
     rev = finalAttrs.version;
-    hash = "sha256-AW9jcfnGM1Wi3bPKBfP8rZXjRAbwn8FIlue3SxgWGIA=";
+    hash = "sha256-Kho8zJpWC3ibaX8cbIxnKGWulMEMbBMjmd5qnR2epRQ=";
   };
 
   nativeBuildInputs = [
