From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.cmdliner: 1.3.0 -> 2.1.0
Date: Tue, 30 Sep 2025 00:53:44 +0000
Message-ID: <447356.patch.b7295587482e@nixpkgs.nixlore.dev>
In-Reply-To: <447356@nixpkgs.nixlore.dev>
References: <447356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447356/commits/b7295587482e3dee3535ce5da99ae8d7c04acf2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cmdliner/1_1.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/cmdliner/1_1.nix b/pkgs/development/ocaml-modules/cmdliner/1_1.nix
index 521b9b53168c..87badf145419 100644
--- a/pkgs/development/ocaml-modules/cmdliner/1_1.nix
+++ b/pkgs/development/ocaml-modules/cmdliner/1_1.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "cmdliner";
-  version = "1.3.0";
+  version = "2.1.0";
 
   src = fetchurl {
     url = "https://erratique.ch/software/${pname}/releases/${pname}-${version}.tbz";
-    sha256 = "sha256-joGA9XO0QPanqMII2rLK5KgjhP7HMtInhNG7bmQWjLs=";
+    sha256 = "sha256-iBTGFM1D1S/R68ivWjHZElwhTEmPpgVmDk7Rlf+ENOk=";
   };
 
   nativeBuildInputs = [ ocaml ];
