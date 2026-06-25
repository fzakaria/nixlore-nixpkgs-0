From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ppx_mikmatch: 1.4 -> 1.5
Date: Thu, 25 Jun 2026 19:41:16 +0000
Message-ID: <535376.patch.519828066756@nixpkgs.nixlore.dev>
In-Reply-To: <535376@nixpkgs.nixlore.dev>
References: <535376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535376/commits/5198280667566c172946a8e6e5bf753865934052
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ppx_mikmatch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ppx_mikmatch/default.nix b/pkgs/development/ocaml-modules/ppx_mikmatch/default.nix
index c77a609606dd..02590582b002 100644
--- a/pkgs/development/ocaml-modules/ppx_mikmatch/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_mikmatch/default.nix
@@ -10,11 +10,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "ppx_mikmatch";
-  version = "1.4";
+  version = "1.5";
   src = fetchurl {
     name = "ppx_mikmatch-${finalAttrs.version}.tar.gz";
     url = "https://codeload.github.com/ahrefs/ppx_mikmatch/tar.gz/refs/tags/${finalAttrs.version}";
-    hash = "sha256-KrtE3vyHM/Az6xXrniw9zwiCiqxAVUoTVRRwGSwDczI=";
+    hash = "sha256-tDp4iYJLzfVKB6VBWrHtT2jrHDtJCEPVplSNrXX5wek=";
   };
 
   minimalOCamlVersion = "5.3";
