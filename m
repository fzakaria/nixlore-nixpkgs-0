From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPacakages.console{,-eio}:_0.10.0_=E2=86=92_0.1?= =?utf-8?q?0.1?=
Date: Wed, 18 Nov 2026 09:52:39 +0000
Message-ID: <589860.patch.3df4a9f0243c@nixpkgs.nixlore.dev>
In-Reply-To: <589860@nixpkgs.nixlore.dev>
References: <589860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589860/commits/3df4a9f0243c4fcd8625923838c591c09573a4b4
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/console/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/console/default.nix b/pkgs/development/ocaml-modules/console/default.nix
index 52283cf61442..084405e7b519 100644
--- a/pkgs/development/ocaml-modules/console/default.nix
+++ b/pkgs/development/ocaml-modules/console/default.nix
@@ -21,11 +21,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "console";
-  version = "0.10.0";
+  version = "0.10.1";
 
   src = fetchzip {
     url = "https://github.com/samoht/ocaml-console/releases/download/${finalAttrs.version}/console-${finalAttrs.version}.tbz";
-    hash = "sha256-EUvLN1glqaL7sDyqZR37FN/gnTYLz/A5FUPSL/82J28=";
+    hash = "sha256-/tXLPkYfiupXd9oIM3XjYx1qmxrJSvjM1CaQjI9c754=";
   };
 
   minimalOCamlVersion = "5.4";
