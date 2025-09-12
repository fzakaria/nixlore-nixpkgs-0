From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.uuseg: 16.0.0 -> 17.0.0
Date: Fri, 12 Sep 2025 01:58:28 +0000
Message-ID: <442253.patch.ca50e2314845@nixpkgs.nixlore.dev>
In-Reply-To: <442253@nixpkgs.nixlore.dev>
References: <442253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442253/commits/ca50e231484574b5e1761deb7fec4dd58fbaf4eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/uuseg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/uuseg/default.nix b/pkgs/development/ocaml-modules/uuseg/default.nix
index f4f84c61f877..994f2272faaf 100644
--- a/pkgs/development/ocaml-modules/uuseg/default.nix
+++ b/pkgs/development/ocaml-modules/uuseg/default.nix
@@ -9,7 +9,7 @@
   uucp,
   uutf,
   cmdliner,
-  version ? if lib.versionAtLeast ocaml.version "4.14" then "16.0.0" else "15.0.0",
+  version ? if lib.versionAtLeast ocaml.version "4.14" then "17.0.0" else "15.0.0",
   cmdlinerSupport ? lib.versionAtLeast cmdliner.version "1.1",
 }:
 
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     url = "${webpage}/releases/${pname}-${version}.tbz";
     hash =
       {
-        "16.0.0" = "sha256-WAP9uyofhtw6ag6/U4GQAanIFoKWvyA4NgeVweTs/iQ=";
+        "17.0.0" = "sha256-Fn41ajEFbMv3LLkD+zqy76217/kWFS7q9jm9ubc6TI4=";
         "15.0.0" = "sha256-q8x3bia1QaKpzrWFxUmLWIraKqby7TuPNGvbSjkY4eM=";
       }
       ."${version}";
