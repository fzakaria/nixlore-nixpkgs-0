From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] ocamlPackages.uuseg: 16.0.0 -> 17.0.0
Date: Fri, 26 Sep 2025 09:32:46 +0000
Message-ID: <446288.patch.03472510bbce@nixpkgs.nixlore.dev>
In-Reply-To: <446288@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288/commits/03472510bbce76ef73f22d5e948597bb5f4bd087
X-GitHub-Login: DannyDannyDanny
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
