From: "Alexander Bantyev" <balsoft@balsoft.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opam2json: 0.4 -> 0.5
Date: Wed, 24 Jun 2026 05:15:15 +0000
Message-ID: <534817.patch.bc147c0cd05e@nixpkgs.nixlore.dev>
In-Reply-To: <534817@nixpkgs.nixlore.dev>
References: <534817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534817/commits/bc147c0cd05e2e07a87fe94baccacae2b6783bb4
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opam2json/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opam2json/package.nix b/pkgs/by-name/op/opam2json/package.nix
index be0a3a05edf4..530d6f331a8a 100644
--- a/pkgs/by-name/op/opam2json/package.nix
+++ b/pkgs/by-name/op/opam2json/package.nix
@@ -7,19 +7,19 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "opam2json";
-  version = "0.4";
+  version = "0.5";
 
   src = fetchFromGitHub {
     owner = "tweag";
     repo = "opam2json";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-5pXfbUfpVABtKbii6aaI2EdAZTjHJ2QntEf0QD2O5AM=";
+    sha256 = "sha256-rBGN9TERADPXiehNe1/9emO6QqYPrTwSoMdB+BVEWpM=";
   };
 
   buildInputs = with ocamlPackages; [
     yojson
     opam-file-format
-    cmdliner_1
+    cmdliner
   ];
   nativeBuildInputs = with ocamlPackages; [
     ocaml
