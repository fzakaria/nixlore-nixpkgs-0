From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.logs: remove result
Date: Mon, 04 Aug 2025 07:52:32 +0000
Message-ID: <430848.patch.0580fb2f9c4f@nixpkgs.nixlore.dev>
In-Reply-To: <430848@nixpkgs.nixlore.dev>
References: <430848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430848/commits/0580fb2f9c4f940899907d34232d66e7c7a12b51
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/logs/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/logs/default.nix b/pkgs/development/ocaml-modules/logs/default.nix
index 864ec2e97077..9542778b5353 100644
--- a/pkgs/development/ocaml-modules/logs/default.nix
+++ b/pkgs/development/ocaml-modules/logs/default.nix
@@ -13,7 +13,6 @@
   js_of_ocaml-compiler,
   lwtSupport ? true,
   lwt,
-  result,
 }:
 let
   pname = "logs";
@@ -60,7 +59,6 @@ buildTopkgPackage rec {
   };
 
   buildInputs = [ topkg ] ++ optional_buildInputs;
-  propagatedBuildInputs = [ result ];
 
   strictDeps = true;
 
