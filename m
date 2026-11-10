From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/6]_ocamlPackages.k7:_0.9.0_=E2=86=92_0.10.0?=
Date: Tue, 10 Nov 2026 14:36:35 +0000
Message-ID: <586157.patch.afa140326fe4@nixpkgs.nixlore.dev>
In-Reply-To: <586157@nixpkgs.nixlore.dev>
References: <586157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586157/commits/afa140326fe4952e46ee3faf371c015a2ae5b382
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/k7/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/k7/default.nix b/pkgs/development/ocaml-modules/k7/default.nix
index be724ad6da74..44499e5ec333 100644
--- a/pkgs/development/ocaml-modules/k7/default.nix
+++ b/pkgs/development/ocaml-modules/k7/default.nix
@@ -23,11 +23,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "k7";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchzip {
     url = "https://github.com/samoht/ocaml-k7/releases/download/${finalAttrs.version}/k7-${finalAttrs.version}.tbz";
-    hash = "sha256-XBbRQxdsgtrLyseGf8TE4A9WCl5OWF4qt3tW+almgU0=";
+    hash = "sha256-dbioJMCIMsklCZOtiI3iwF1luTkzVQVjzVGtB4uIGVQ=";
   };
 
   minimalOCamlVersion = "5.4";
