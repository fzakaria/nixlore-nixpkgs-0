From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.prometheus: 1.3 -> 2.0
Date: Fri, 07 Aug 2026 19:34:00 +0000
Message-ID: <550291.patch.d36c9e13d6c3@nixpkgs.nixlore.dev>
In-Reply-To: <550291@nixpkgs.nixlore.dev>
References: <550291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550291/commits/d36c9e13d6c37ca37ce6d40d5024c49da252e7e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/prometheus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/prometheus/default.nix b/pkgs/development/ocaml-modules/prometheus/default.nix
index 93ebde2a443f..a6a43ebc9f3f 100644
--- a/pkgs/development/ocaml-modules/prometheus/default.nix
+++ b/pkgs/development/ocaml-modules/prometheus/default.nix
@@ -10,11 +10,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "prometheus";
-  version = "1.3";
+  version = "2.0";
 
   src = fetchurl {
     url = "https://github.com/mirage/prometheus/releases/download/v${finalAttrs.version}/prometheus-${finalAttrs.version}.tbz";
-    hash = "sha256-4C0UzwaCgqtk5SGIY89rg0dxdrKm63lhdcOaQAa20L8=";
+    hash = "sha256-lMtelWBtX/F7TRGAHq0eoZgcBrF7CElQ16Aykz2ZGoM=";
   };
 
   propagatedBuildInputs = [
