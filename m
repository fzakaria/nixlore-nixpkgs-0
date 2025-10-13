From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ppx_import: 1.11.0 -> 1.12.0
Date: Mon, 13 Oct 2025 20:24:39 +0000
Message-ID: <451776.patch.fa25ebc49a65@nixpkgs.nixlore.dev>
In-Reply-To: <451776@nixpkgs.nixlore.dev>
References: <451776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451776/commits/fa25ebc49a6548f574ce568015907f9477c880ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ppx_import/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ppx_import/default.nix b/pkgs/development/ocaml-modules/ppx_import/default.nix
index 349bb527b3da..28bbfd97f5b8 100644
--- a/pkgs/development/ocaml-modules/ppx_import/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_import/default.nix
@@ -7,7 +7,7 @@
   ppx_deriving,
   ppx_sexp_conv,
   ppxlib,
-  version ? if lib.versionAtLeast ocaml.version "4.11" then "1.11.0" else "1.9.1",
+  version ? if lib.versionAtLeast ocaml.version "4.11" then "1.12.0" else "1.9.1",
 }:
 
 lib.throwIfNot (lib.versionAtLeast ppxlib.version "0.24.0")
@@ -30,7 +30,7 @@ lib.throwIfNot (lib.versionAtLeast ppxlib.version "0.24.0")
       hash =
         {
           "1.9.1" = "sha256-0bSY4u44Ds84XPIbcT5Vt4AG/4PkzFKMl9CDGFZyIdI=";
-          "1.11.0" = "sha256-Jmfv1IkQoaTkyxoxp9FI0ChNESqCaoDsA7D4ZUbOrBo=";
+          "1.12.0" = "sha256-1vpYHFl0rEdG3hE+6BCpWmfLvdLvoEx+Jxq0DFrRdJc=";
         }
         ."${version}";
     };
