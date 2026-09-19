From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.uucp: 17.0.0 -> 18.0.0
Date: Sat, 19 Sep 2026 03:31:19 +0000
Message-ID: <564770.patch.3791de9ac64f@nixpkgs.nixlore.dev>
In-Reply-To: <564770@nixpkgs.nixlore.dev>
References: <564770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564770/commits/3791de9ac64fa2580475d368750e3ecfac704faf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/uucp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/uucp/default.nix b/pkgs/development/ocaml-modules/uucp/default.nix
index 43f29e738079..4b56214af337 100644
--- a/pkgs/development/ocaml-modules/uucp/default.nix
+++ b/pkgs/development/ocaml-modules/uucp/default.nix
@@ -15,11 +15,11 @@
 stdenv.mkDerivation (finalAttrs: {
   name = "ocaml${ocaml.version}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "uucp";
-  version = "17.0.0";
+  version = "18.0.0";
 
   src = fetchurl {
     url = "https://erratique.ch/software/uucp/releases/uucp-${finalAttrs.version}.tbz";
-    hash = "sha256-mSQtTn4DYa15pYWFt0J+/BEpJRaa+6uIKnifMV4Euhs=";
+    hash = "sha256-ut7cfFg6entCN2O625f5/UuWmQa5NFyFQifDje1jI/w=";
   };
 
   nativeBuildInputs = [
