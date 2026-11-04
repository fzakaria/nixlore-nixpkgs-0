From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.bstr: 0.1.2 -> 0.1.3
Date: Wed, 04 Nov 2026 11:11:08 +0000
Message-ID: <583147.patch.ad20f02468d4@nixpkgs.nixlore.dev>
In-Reply-To: <583147@nixpkgs.nixlore.dev>
References: <583147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583147/commits/ad20f02468d4a60c82b1626b79324f70e3701d93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/bstr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/bstr/default.nix b/pkgs/development/ocaml-modules/bstr/default.nix
index 0b42513ad58c..c8e529de83a5 100644
--- a/pkgs/development/ocaml-modules/bstr/default.nix
+++ b/pkgs/development/ocaml-modules/bstr/default.nix
@@ -6,13 +6,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "bstr";
-  version = "0.1.2";
+  version = "0.1.3";
 
   minimalOCamlVersion = "4.13";
 
   src = fetchurl {
     url = "https://github.com/robur-coop/bstr/releases/download/v${finalAttrs.version}/bstr-${finalAttrs.version}.tbz";
-    hash = "sha256-J283wah5jbIifWA+S6R/6fTDa837LnQO8dPTr/OS1LI=";
+    hash = "sha256-abmwHGYAWshJK3m9VBx4yIXPJrpbZULCuYmLYIEPEnw=";
   };
 
   meta = {
