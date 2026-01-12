From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages_latest.tls-lwt: 2.0.2 -> 2.0.3
Date: Mon, 12 Jan 2026 19:20:52 +0000
Message-ID: <479450.patch.8158f9d35af0@nixpkgs.nixlore.dev>
In-Reply-To: <479450@nixpkgs.nixlore.dev>
References: <479450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479450/commits/8158f9d35af04e12a33baa5766aceb0f43a3092f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/tls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/tls/default.nix b/pkgs/development/ocaml-modules/tls/default.nix
index aad75e3e3e9c..bef16e2fc468 100644
--- a/pkgs/development/ocaml-modules/tls/default.nix
+++ b/pkgs/development/ocaml-modules/tls/default.nix
@@ -18,11 +18,11 @@
 
 buildDunePackage rec {
   pname = "tls";
-  version = "2.0.2";
+  version = "2.0.3";
 
   src = fetchurl {
     url = "https://github.com/mirleft/ocaml-tls/releases/download/v${version}/tls-${version}.tbz";
-    hash = "sha256-m6UP0M0gyb4bbJmA8NcTQ8wxdEbbVSF+s5k3rEqMsho=";
+    hash = "sha256-1xWbp0Xz2i5zhENT8CD9vHZzk4grR1Zfi2G5QcNRw9c=";
   };
 
   minimalOCamlVersion = "4.08";
