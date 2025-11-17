From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.pcre2: 8.0.3 -> 8.0.4
Date: Mon, 17 Nov 2025 00:36:23 +0000
Message-ID: <462423.patch.8a5553c7c466@nixpkgs.nixlore.dev>
In-Reply-To: <462423@nixpkgs.nixlore.dev>
References: <462423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462423/commits/8a5553c7c4669070daabceb7aa80fcd589962482
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/pcre2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/pcre2/default.nix b/pkgs/development/ocaml-modules/pcre2/default.nix
index ec5277d4bfbe..858ad3a125d1 100644
--- a/pkgs/development/ocaml-modules/pcre2/default.nix
+++ b/pkgs/development/ocaml-modules/pcre2/default.nix
@@ -4,7 +4,7 @@
   buildDunePackage,
   dune-configurator,
   pcre2,
-  version ? "8.0.3",
+  version ? "8.0.4",
 }:
 
 buildDunePackage {
@@ -17,7 +17,7 @@ buildDunePackage {
     owner = "camlp5";
     repo = "pcre2-ocaml";
     tag = version;
-    hash = "sha256-YqzpK4Syh9pP64+bwdSiphdfJdwsWQSaOrpKsoKSWyU=";
+    hash = "sha256-UCz8l7kx8d6wlRzLwIx4+LmkG7mwzxy9Ca2DwMT2u+E=";
   };
 
   buildInputs = [ dune-configurator ];
