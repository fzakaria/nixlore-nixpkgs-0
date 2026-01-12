From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages_latest.trace: 0.5 -> 0.10.1
Date: Mon, 12 Jan 2026 20:36:33 +0000
Message-ID: <479476.patch.dda1037d9e83@nixpkgs.nixlore.dev>
In-Reply-To: <479476@nixpkgs.nixlore.dev>
References: <479476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479476/commits/dda1037d9e836ad4a7f2f898958d7bfd54c86fc5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/trace/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/trace/default.nix b/pkgs/development/ocaml-modules/trace/default.nix
index dbc492efee40..f1a0b92c4904 100644
--- a/pkgs/development/ocaml-modules/trace/default.nix
+++ b/pkgs/development/ocaml-modules/trace/default.nix
@@ -6,13 +6,13 @@
 
 buildDunePackage rec {
   pname = "trace";
-  version = "0.5";
+  version = "0.10.1";
 
   minimalOCamlVersion = "4.07";
 
   src = fetchurl {
     url = "https://github.com/c-cube/ocaml-trace/releases/download/v${version}/trace-${version}.tbz";
-    hash = "sha256-l0NvWPGBd1WR+b50WXEYfptuCUjda8MlZ/o5YngRNIg=";
+    hash = "sha256-C1EhorPKDw2FABeGUzMlnzE86D93u6VNqVb5yvu6bjQ=";
   };
 
   meta = {
