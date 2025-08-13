From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.multipart_form: 0.6.0 -> 0.7.0
Date: Wed, 13 Aug 2025 16:28:57 +0000
Message-ID: <433433.patch.d7d8907aee15@nixpkgs.nixlore.dev>
In-Reply-To: <433433@nixpkgs.nixlore.dev>
References: <433433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433433/commits/d7d8907aee150e8f57f497e628fc27ad2024bebc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/multipart_form/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/multipart_form/default.nix b/pkgs/development/ocaml-modules/multipart_form/default.nix
index b020eb21a376..98166d7d1577 100644
--- a/pkgs/development/ocaml-modules/multipart_form/default.nix
+++ b/pkgs/development/ocaml-modules/multipart_form/default.nix
@@ -16,11 +16,11 @@
 
 buildDunePackage rec {
   pname = "multipart_form";
-  version = "0.6.0";
+  version = "0.7.0";
 
   src = fetchurl {
     url = "https://github.com/dinosaure/multipart_form/releases/download/v${version}/multipart_form-${version}.tbz";
-    hash = "sha256-oOMpwyPP+q1BZ81a+HpooeaglUZgDxdz2MDNLygGIRY=";
+    hash = "sha256-IqGGnDJtE0OKrtt+ah1Cy9zx4wavEl9eXXjZSh/M2JE=";
   };
 
   propagatedBuildInputs = [
