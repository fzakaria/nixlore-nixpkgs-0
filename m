From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.digestif: 1.4.0 -> 1.4.1
Date: Tue, 27 Oct 2026 20:05:46 +0000
Message-ID: <579772.patch.a255f7a27b3c@nixpkgs.nixlore.dev>
In-Reply-To: <579772@nixpkgs.nixlore.dev>
References: <579772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579772/commits/a255f7a27b3cc904c40a982be7caa2c52533aaac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/digestif/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/digestif/default.nix b/pkgs/development/ocaml-modules/digestif/default.nix
index 1500a78d5bb9..fe4e036bd0af 100644
--- a/pkgs/development/ocaml-modules/digestif/default.nix
+++ b/pkgs/development/ocaml-modules/digestif/default.nix
@@ -10,11 +10,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "digestif";
-  version = "1.4.0";
+  version = "1.4.1";
 
   src = fetchurl {
     url = "https://github.com/mirage/digestif/releases/download/v${finalAttrs.version}/digestif-${finalAttrs.version}.tbz";
-    hash = "sha256-AkfSaRy6DjiC6BlnOZsoQgr1eIG2XLZRyVQnoWAeYbM=";
+    hash = "sha256-2amLFiGWUd7965lsedGr7tOv8wm6wDlMmPkfog8rjvk=";
   };
 
   propagatedBuildInputs = [ eqaf ];
