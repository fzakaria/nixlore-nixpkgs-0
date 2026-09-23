From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.kdf: 1.1.1 -> 1.1.2
Date: Wed, 23 Sep 2026 13:47:17 +0000
Message-ID: <566209.patch.e47a8ee019db@nixpkgs.nixlore.dev>
In-Reply-To: <566209@nixpkgs.nixlore.dev>
References: <566209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566209/commits/e47a8ee019db6b1b8d4697310620832485177230
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/kdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/kdf/default.nix b/pkgs/development/ocaml-modules/kdf/default.nix
index 7e55cc417b2b..fa7c229ee057 100644
--- a/pkgs/development/ocaml-modules/kdf/default.nix
+++ b/pkgs/development/ocaml-modules/kdf/default.nix
@@ -10,11 +10,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "kdf";
-  version = "1.1.1";
+  version = "1.1.2";
 
   src = fetchurl {
     url = "https://github.com/robur-coop/kdf/releases/download/v${finalAttrs.version}/kdf-${finalAttrs.version}.tbz";
-    hash = "sha256-ki79+A01uPyw7H0BQ0APRbuYbLHHFdcX1UAvERz4+OU=";
+    hash = "sha256-oyfh2qstNn11svuoX16CeIYpUiX5TAnmjiSi4qdQgQA=";
   };
 
   propagatedBuildInputs = [
