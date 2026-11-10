From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_6/6]_ocamlPackages.console:_0.9.0_=E2=86=92_0.10.0?=
Date: Tue, 10 Nov 2026 14:36:36 +0000
Message-ID: <586157.patch.4f569ffbf1aa@nixpkgs.nixlore.dev>
In-Reply-To: <586157@nixpkgs.nixlore.dev>
References: <586157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586157/commits/4f569ffbf1aada4bf090878dab8d83977a0d6cf5
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/console/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/console/default.nix b/pkgs/development/ocaml-modules/console/default.nix
index 4a1528e8a1d3..52283cf61442 100644
--- a/pkgs/development/ocaml-modules/console/default.nix
+++ b/pkgs/development/ocaml-modules/console/default.nix
@@ -21,11 +21,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "console";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchzip {
     url = "https://github.com/samoht/ocaml-console/releases/download/${finalAttrs.version}/console-${finalAttrs.version}.tbz";
-    hash = "sha256-6gABaGs48TAXGMSsipeT1/o1sHYq0v0GLnSgPMbFgQM=";
+    hash = "sha256-EUvLN1glqaL7sDyqZR37FN/gnTYLz/A5FUPSL/82J28=";
   };
 
   minimalOCamlVersion = "5.4";
