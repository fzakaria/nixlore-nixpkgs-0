From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.hermes-nvim: 0.17.0 -> 0.18.0
Date: Mon, 02 Nov 2026 09:51:30 +0000
Message-ID: <582166.patch.095f09f2b0df@nixpkgs.nixlore.dev>
In-Reply-To: <582166@nixpkgs.nixlore.dev>
References: <582166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582166/commits/095f09f2b0df3b9b625ac293a37461bb29c65afd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/hermes-nvim/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/hermes-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/hermes-nvim/default.nix
index 95717451eefa..20c6d37357ee 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/hermes-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/hermes-nvim/default.nix
@@ -17,11 +17,11 @@
 }:
 
 let
-  version = "0.17.0";
+  version = "0.18.0";
 
   src = fetchzip {
     url = "https://github.com/Ruddickmg/hermes.nvim/archive/refs/tags/v${version}.tar.gz";
-    hash = "sha256-QFrf8xe9beUznRCnClVLGTdMw9buFQk0QOAWED2+PQE=";
+    hash = "sha256-zKBnchG3smzgXF2oyUqHAHS6+vW6WZTOYHhIpItGS+U=";
   };
 
   dejavuFont = fetchzip {
@@ -61,7 +61,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit version src;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-5dd/Z8GyXgR50LydWKz+8y4BWpR6bOoYu+5K9lRF4yc=";
+  cargoHash = "sha256-9gpMH1SwbvkjXynJ7FIBZ6VTcFIG9DUGukRP0Q3BIQw=";
 
   cargoBuildFeatures = [ "with-icons" ];
 
