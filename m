From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.caqti: 2.3.2 -> 3.1.0
Date: Tue, 07 Jul 2026 15:46:27 +0000
Message-ID: <539309.patch.0c9e686e3178@nixpkgs.nixlore.dev>
In-Reply-To: <539309@nixpkgs.nixlore.dev>
References: <539309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539309/commits/0c9e686e3178626301ae148320e244b637fff3e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/caqti/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/caqti/default.nix b/pkgs/development/ocaml-modules/caqti/default.nix
index 006f00de067d..3dff333e5100 100644
--- a/pkgs/development/ocaml-modules/caqti/default.nix
+++ b/pkgs/development/ocaml-modules/caqti/default.nix
@@ -19,13 +19,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "caqti";
-  version = "2.3.2";
+  version = "3.1.0";
 
   minimalOCamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/paurkedal/ocaml-caqti/releases/download/v${finalAttrs.version}/caqti-v${finalAttrs.version}.tbz";
-    hash = "sha256-j2wXJLWawipcZXyeU7mhcG457NRi6ClYsM6ojkPwq6c=";
+    hash = "sha256-Q8/X1BYnviaUSdHxfElih20rOD0S/owFdODgeqPZUkM=";
   };
 
   buildInputs = [ dune-site ];
