From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_nixtamal:_0.3.1-beta_=E2=86=92_1.0.0?=
Date: Fri, 13 Feb 2026 11:48:32 +0000
Message-ID: <490090.patch.ee752677152d@nixpkgs.nixlore.dev>
In-Reply-To: <490090@nixpkgs.nixlore.dev>
References: <490090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490090/commits/ee752677152da7033eb67dfbd0c0be62eada9bc1
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixtamal/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixtamal/package.nix b/pkgs/by-name/ni/nixtamal/package.nix
index 83009b5f6472..c358e2aa6cfc 100644
--- a/pkgs/by-name/ni/nixtamal/package.nix
+++ b/pkgs/by-name/ni/nixtamal/package.nix
@@ -8,6 +8,7 @@
   makeBinaryWrapper,
   coreutils,
   nix-prefetch-darcs,
+  nix-prefetch-fossil,
   nix-prefetch-git,
   nix-prefetch-pijul,
   testers,
@@ -16,7 +17,7 @@
 
 ocamlPackages.buildDunePackage (finalAttrs: {
   pname = "nixtamal";
-  version = "0.3.1-beta";
+  version = "1.0.0";
   release_year = 2026;
 
   minimalOCamlVersion = "5.3";
@@ -25,7 +26,7 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     url = "https://darcs.toastal.in.th/nixtamal/stable/";
     mirrors = [ "https://smeder.ee/~toastal/nixtamal.darcs" ];
     rev = finalAttrs.version;
-    hash = "sha256-ePJs3HygB1xwDzVM4KiqmhiLdZHUpZyzybEf23wmKm8=";
+    hash = "sha256-PJ03psJhRHq0ud/mXuUZSzpQ9RhO3p4s+lrGcHek3Rc=";
   };
 
   nativeBuildInputs = [
@@ -76,6 +77,7 @@ ocamlPackages.buildDunePackage (finalAttrs: {
       lib.makeBinPath [
         coreutils
         nix-prefetch-darcs
+        nix-prefetch-fossil
         nix-prefetch-git
         nix-prefetch-pijul
       ]
@@ -100,7 +102,7 @@ ocamlPackages.buildDunePackage (finalAttrs: {
       • Automate the manual work of input pinning, allowing to lock & refresh inputs
       • Declaritive KDL manifest file over imperative CLI flags
       • Host, forge, VCS-agnostic
-      • Choose eval time fetchers (builtins) or build time fetchers (Nixpkgs, default) — which opens up fetching Darcs & Pijul
+      • Choose eval time fetchers (builtins) or build time fetchers (Nixpkgs, default) — which opens up fetching Darcs, Pijul, & Fossil
       • Supports mirrors
       • Override hash algorithm on a per-project & per-input basis — including BLAKE3 support
       • Custom freshness commands
