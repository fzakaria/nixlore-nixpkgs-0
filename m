From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.testo: 0.4.0 -> 0.5.0
Date: Wed, 06 May 2026 03:32:31 +0000
Message-ID: <517122.patch.36a7bcab7df1@nixpkgs.nixlore.dev>
In-Reply-To: <517122@nixpkgs.nixlore.dev>
References: <517122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517122/commits/36a7bcab7df1597a35c2e8ac9506e8622f99d45e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/testo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/testo/default.nix b/pkgs/development/ocaml-modules/testo/default.nix
index 0db198af0e5a..a9c3cbf0c065 100644
--- a/pkgs/development/ocaml-modules/testo/default.nix
+++ b/pkgs/development/ocaml-modules/testo/default.nix
@@ -8,11 +8,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "testo";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchurl {
     url = "https://github.com/mjambon/testo/releases/download/${finalAttrs.version}/testo-${finalAttrs.version}.tbz";
-    hash = "sha256-cPm+FSS1fCj3PCyEk37p93lHjpH6NZ3GNkKJjdExaXs=";
+    hash = "sha256-95Gdn5+kVxxbGtYn36jAXk15+GVHRaa+szO5W0WWEbE=";
   };
 
   propagatedBuildInputs = [
