From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_nixtamal:_1.10.1_=E2=86=92_2.0.0?=
Date: Sun, 27 Sep 2026 11:25:29 +0000
Message-ID: <567439.patch.609e2359157a@nixpkgs.nixlore.dev>
In-Reply-To: <567439@nixpkgs.nixlore.dev>
References: <567439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567439/commits/609e2359157a9a439a6f21f0c97a1e0f15e1de73
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixtamal/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixtamal/package.nix b/pkgs/by-name/ni/nixtamal/package.nix
index fe12acece5f8..bb39527b413c 100644
--- a/pkgs/by-name/ni/nixtamal/package.nix
+++ b/pkgs/by-name/ni/nixtamal/package.nix
@@ -21,7 +21,7 @@
 
 ocamlPackages.buildDunePackage (finalAttrs: {
   pname = "nixtamal";
-  version = "1.10.1";
+  version = "2.0.0";
   release_year = 2026;
 
   minimalOCamlVersion = "5.3";
@@ -30,7 +30,7 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     url = "https://darcs.toastal.in.th/nixtamal/stable/";
     mirrors = [ "https://smeder.ee/~toastal/nixtamal.darcs" ];
     rev = finalAttrs.version;
-    hash = "sha256-cKYsuwUq2IVr50Tnc7qzMZANkldFAVDaXFWfgx7i8Ks=";
+    hash = "sha256-7DW0M1rjEMf6hk9niMf9LShD5+xsY2MA4Lf8DElfx3g=";
   };
 
   nativeBuildInputs = [
@@ -61,7 +61,9 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     (jsont.override {
       withBrr = false;
       withBytesrw = true;
+      withTypegist = false;
     })
+    ppx_blob
     kdl
     logs
     saturn
