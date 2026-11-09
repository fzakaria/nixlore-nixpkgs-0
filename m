From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.digestif: 1.4.1 -> 1.4.2
Date: Mon, 09 Nov 2026 21:41:01 +0000
Message-ID: <585714.patch.a0a485571df9@nixpkgs.nixlore.dev>
In-Reply-To: <585714@nixpkgs.nixlore.dev>
References: <585714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585714/commits/a0a485571df9b6abda83c83ae28d056cebde4d61
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/digestif/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/digestif/default.nix b/pkgs/development/ocaml-modules/digestif/default.nix
index fe4e036bd0af..b6d7c9fa202a 100644
--- a/pkgs/development/ocaml-modules/digestif/default.nix
+++ b/pkgs/development/ocaml-modules/digestif/default.nix
@@ -10,11 +10,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "digestif";
-  version = "1.4.1";
+  version = "1.4.2";
 
   src = fetchurl {
     url = "https://github.com/mirage/digestif/releases/download/v${finalAttrs.version}/digestif-${finalAttrs.version}.tbz";
-    hash = "sha256-2amLFiGWUd7965lsedGr7tOv8wm6wDlMmPkfog8rjvk=";
+    hash = "sha256-Df+Aeg5vN1Kh0Hx5aCDEpnMN47pHiclxC+/ZYFE40y4=";
   };
 
   propagatedBuildInputs = [ eqaf ];
