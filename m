From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_nixtamal:_2.1.0_=E2=86=92_2.2.0?=
Date: Fri, 16 Oct 2026 08:26:58 +0000
Message-ID: <574759.patch.dce33ccbb0d7@nixpkgs.nixlore.dev>
In-Reply-To: <574759@nixpkgs.nixlore.dev>
References: <574759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574759/commits/dce33ccbb0d751121d0362dc8efdb6e7d82a02df
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixtamal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixtamal/package.nix b/pkgs/by-name/ni/nixtamal/package.nix
index a3cb5929e1c6..d78b68f09655 100644
--- a/pkgs/by-name/ni/nixtamal/package.nix
+++ b/pkgs/by-name/ni/nixtamal/package.nix
@@ -22,7 +22,7 @@
 
 ocamlPackages.buildDunePackage (finalAttrs: {
   pname = "nixtamal";
-  version = "2.1.0";
+  version = "2.2.0";
   release_year = 2026;
 
   minimalOCamlVersion = "5.3";
@@ -31,7 +31,7 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     url = "https://darcs.toastal.in.th/nixtamal/stable/";
     mirrors = [ "https://smeder.ee/~toastal/nixtamal.darcs" ];
     rev = finalAttrs.version;
-    hash = "sha256-dx+0X9mKawQFB1KV/oceCajiUq9/DxeGcC6+FT3mJmc=";
+    hash = "sha256-poqFE1I6Bm/F77ziBjvfNaJxao8Q3wIHOEayEUX0bfw=";
   };
 
   outputs = [
