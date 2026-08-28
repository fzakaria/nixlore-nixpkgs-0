From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.miou: 0.8.0 -> 0.9.0
Date: Fri, 28 Aug 2026 13:56:40 +0000
Message-ID: <557390.patch.8373ecfa80bf@nixpkgs.nixlore.dev>
In-Reply-To: <557390@nixpkgs.nixlore.dev>
References: <557390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557390/commits/8373ecfa80bf1ecba6b1e007b37ca190ea3ddfcc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/miou/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/miou/default.nix b/pkgs/development/ocaml-modules/miou/default.nix
index 0557daab4f82..e2ccebb620fe 100644
--- a/pkgs/development/ocaml-modules/miou/default.nix
+++ b/pkgs/development/ocaml-modules/miou/default.nix
@@ -7,13 +7,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "miou";
-  version = "0.8.0";
+  version = "0.9.0";
 
   minimalOCamlVersion = "5.1";
 
   src = fetchurl {
     url = "https://github.com/robur-coop/miou/releases/download/v${finalAttrs.version}/miou-${finalAttrs.version}.tbz";
-    hash = "sha256-jMBfd6I2gKUqMAjUYa/tOyEMKcbMzazREyMsQbq3ifo=";
+    hash = "sha256-/rmbvYOm/zmbXxquCQfP195dVVAzAa3d5etlPMkcOKE=";
   };
 
   buildInputs = [ dune-configurator ];
