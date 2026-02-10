From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.multipart_form-miou: 0.7.0 -> 0.8.0
Date: Tue, 10 Feb 2026 19:31:43 +0000
Message-ID: <489178.patch.d0eaf3074954@nixpkgs.nixlore.dev>
In-Reply-To: <489178@nixpkgs.nixlore.dev>
References: <489178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489178/commits/d0eaf3074954c362b83f4c10c6e07ea1cc6951b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/multipart_form/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/multipart_form/default.nix b/pkgs/development/ocaml-modules/multipart_form/default.nix
index 98166d7d1577..3e308c282ae9 100644
--- a/pkgs/development/ocaml-modules/multipart_form/default.nix
+++ b/pkgs/development/ocaml-modules/multipart_form/default.nix
@@ -16,11 +16,11 @@
 
 buildDunePackage rec {
   pname = "multipart_form";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchurl {
     url = "https://github.com/dinosaure/multipart_form/releases/download/v${version}/multipart_form-${version}.tbz";
-    hash = "sha256-IqGGnDJtE0OKrtt+ah1Cy9zx4wavEl9eXXjZSh/M2JE=";
+    hash = "sha256-lQdAZ5vmBOhkH1V3MuqYi+UGpyJPsSkoU6kEGYvchWA=";
   };
 
   propagatedBuildInputs = [
