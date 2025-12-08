From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.prometheus: 1.2 -> 1.3
Date: Mon, 08 Dec 2025 13:32:53 +0000
Message-ID: <468982.patch.24d840ac98c3@nixpkgs.nixlore.dev>
In-Reply-To: <468982@nixpkgs.nixlore.dev>
References: <468982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468982/commits/24d840ac98c3b1e9c33fa2368fa0768c0b54bcf4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/prometheus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/prometheus/default.nix b/pkgs/development/ocaml-modules/prometheus/default.nix
index 859043639858..c8d1be3df407 100644
--- a/pkgs/development/ocaml-modules/prometheus/default.nix
+++ b/pkgs/development/ocaml-modules/prometheus/default.nix
@@ -12,11 +12,11 @@
 
 buildDunePackage rec {
   pname = "prometheus";
-  version = "1.2";
+  version = "1.3";
 
   src = fetchurl {
     url = "https://github.com/mirage/prometheus/releases/download/v${version}/prometheus-${version}.tbz";
-    sha256 = "sha256-g2Q6ApprbecdFANO7i6U/v8dCHVcSkHVg9wVMKtVW8s=";
+    sha256 = "sha256-4C0UzwaCgqtk5SGIY89rg0dxdrKm63lhdcOaQAa20L8=";
   };
 
   duneVersion = "3";
