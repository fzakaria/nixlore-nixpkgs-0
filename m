From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocaml_pcre: 8.0.4 -> 8.0.5
Date: Mon, 21 Jul 2025 05:57:59 +0000
Message-ID: <427064.patch.e10336d8c349@nixpkgs.nixlore.dev>
In-Reply-To: <427064@nixpkgs.nixlore.dev>
References: <427064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427064/commits/e10336d8c3495dd11656203f4c05e572c0c6d9e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/pcre/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/pcre/default.nix b/pkgs/development/ocaml-modules/pcre/default.nix
index ec1527ceb20d..d195564aa602 100644
--- a/pkgs/development/ocaml-modules/pcre/default.nix
+++ b/pkgs/development/ocaml-modules/pcre/default.nix
@@ -8,7 +8,7 @@
 
 buildDunePackage rec {
   pname = "pcre";
-  version = "8.0.4";
+  version = "8.0.5";
 
   useDune2 = true;
 
@@ -16,7 +16,7 @@ buildDunePackage rec {
 
   src = fetchurl {
     url = "https://github.com/mmottl/pcre-ocaml/releases/download/${version}/pcre-${version}.tbz";
-    sha256 = "sha256-CIoy3Co4YnVZ5AkEjkUarqV0u08ZAqU0IQsaL1SnuCA=";
+    sha256 = "sha256-7ZvPiNeBdnrWp8BICv8J1YifL8UA3aDRYgoXhtTkRJA=";
   };
 
   buildInputs = [ dune-configurator ];
