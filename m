From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.multicore-bench:_0.1.4_=E2=86=92_0.1.?= =?utf-8?q?7?=
Date: Fri, 22 Aug 2025 14:30:50 +0000
Message-ID: <435895.patch.d0d5cc3eb9b7@nixpkgs.nixlore.dev>
In-Reply-To: <435895@nixpkgs.nixlore.dev>
References: <435895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435895/commits/d0d5cc3eb9b7b0b9b2a4a62c1cc767258d6d2393
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/multicore-bench/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/multicore-bench/default.nix b/pkgs/development/ocaml-modules/multicore-bench/default.nix
index 7f367f983eea..4e7ecf88a560 100644
--- a/pkgs/development/ocaml-modules/multicore-bench/default.nix
+++ b/pkgs/development/ocaml-modules/multicore-bench/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildDunePackage,
   fetchurl,
+  backoff,
   domain-local-await,
   mtime,
   multicore-magic,
@@ -10,14 +11,15 @@
 
 buildDunePackage rec {
   pname = "multicore-bench";
-  version = "0.1.4";
+  version = "0.1.7";
 
   src = fetchurl {
     url = "https://github.com/ocaml-multicore/multicore-bench/releases/download/${version}/multicore-bench-${version}.tbz";
-    hash = "sha256-iCx5QvhYo/e53cW23Sza2as4aez4HeESVvLPF1DW85A=";
+    hash = "sha256-vrp9yiuTwhijhYjeDKPFRGyh/5LeydKWJSyMLZRRXIM=";
   };
 
   propagatedBuildInputs = [
+    backoff
     domain-local-await
     mtime
     multicore-magic
