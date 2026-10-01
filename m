From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.checkseum: 0.5.3 -> 0.5.4
Date: Thu, 01 Oct 2026 19:53:57 +0000
Message-ID: <569152.patch.6723aba087a0@nixpkgs.nixlore.dev>
In-Reply-To: <569152@nixpkgs.nixlore.dev>
References: <569152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569152/commits/6723aba087a03a3d54a235551bf1964f44ba84f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/checkseum/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/checkseum/default.nix b/pkgs/development/ocaml-modules/checkseum/default.nix
index f3bb3358a11d..f0624e5ec064 100644
--- a/pkgs/development/ocaml-modules/checkseum/default.nix
+++ b/pkgs/development/ocaml-modules/checkseum/default.nix
@@ -13,12 +13,12 @@
 }:
 
 buildDunePackage (finalAttrs: {
-  version = "0.5.3";
+  version = "0.5.4";
   pname = "checkseum";
 
   src = fetchurl {
     url = "https://github.com/mirage/checkseum/releases/download/v${finalAttrs.version}/checkseum-${finalAttrs.version}.tbz";
-    hash = "sha256-uIwRmUNBITo1wj80Fou6enS/P4kFH3e+s52COtzhpTE=";
+    hash = "sha256-CfltUNvXTofKRqC+XvvlP1+I2rAFTz0P+QQPgOkWp/A=";
   };
 
   buildInputs = [ dune-configurator ];
