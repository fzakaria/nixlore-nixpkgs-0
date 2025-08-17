From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] ocamlPackages.mdx: add missing dependency to result
Date: Sun, 17 Aug 2025 17:03:37 +0000
Message-ID: <434509.patch.4e2fc116bebf@nixpkgs.nixlore.dev>
In-Reply-To: <434509@nixpkgs.nixlore.dev>
References: <434509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434509/commits/4e2fc116bebf89c08b55810842949f40be900b7d
X-GitHub-Login: wiwiwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cca779286a4dfd33a04d11954829dfeca0904b79)
---
 pkgs/development/ocaml-modules/mdx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/mdx/default.nix b/pkgs/development/ocaml-modules/mdx/default.nix
index 9d3e992557ef..aa3674970c58 100644
--- a/pkgs/development/ocaml-modules/mdx/default.nix
+++ b/pkgs/development/ocaml-modules/mdx/default.nix
@@ -13,6 +13,7 @@
   camlp-streams,
   lwt,
   re,
+  result,
   csexp,
   gitUpdater,
 }:
@@ -37,6 +38,7 @@ buildDunePackage rec {
     ocaml-version
     camlp-streams
     re
+    result
     findlib
   ];
   checkInputs = [
