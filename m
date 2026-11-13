From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uunf: fix typo of finallAttrs -> finalAttrs
Date: Fri, 13 Nov 2026 15:56:44 +0000
Message-ID: <587737.patch.97624e8d241a@nixpkgs.nixlore.dev>
In-Reply-To: <587737@nixpkgs.nixlore.dev>
References: <587737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587737/commits/97624e8d241aa068a2d22cc182651dbe47583dd4
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/uunf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/uunf/default.nix b/pkgs/development/ocaml-modules/uunf/default.nix
index 63b3cea72f14..81dffb5f1839 100644
--- a/pkgs/development/ocaml-modules/uunf/default.nix
+++ b/pkgs/development/ocaml-modules/uunf/default.nix
@@ -22,8 +22,8 @@ let
     }
     ."${version}";
 in
-stdenv.mkDerivation (finallAttrs: {
-  name = "ocaml${ocaml.version}-${finallAttrs.pname}-${finallAttrs.version}";
+stdenv.mkDerivation (finalAttrs: {
+  name = "ocaml${ocaml.version}-${finalAttrs.pname}-${finalAttrs.version}";
   inherit version pname;
 
   src = fetchurl {
