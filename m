From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages_latest.rpclib: 9.0.0 -> 10.0.0
Date: Mon, 12 Jan 2026 19:34:26 +0000
Message-ID: <479453.patch.3eee11a44e18@nixpkgs.nixlore.dev>
In-Reply-To: <479453@nixpkgs.nixlore.dev>
References: <479453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479453/commits/3eee11a44e185ada99b182a9f2a5cfd986935d65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/rpclib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/rpclib/default.nix b/pkgs/development/ocaml-modules/rpclib/default.nix
index d65d94e97f30..b3552efa5293 100644
--- a/pkgs/development/ocaml-modules/rpclib/default.nix
+++ b/pkgs/development/ocaml-modules/rpclib/default.nix
@@ -12,14 +12,14 @@
 
 buildDunePackage rec {
   pname = "rpclib";
-  version = "9.0.0";
+  version = "10.0.0";
 
   minimalOCamlVersion = "4.08";
   duneVersion = "3";
 
   src = fetchurl {
     url = "https://github.com/mirage/ocaml-rpc/releases/download/${version}/rpclib-${version}.tbz";
-    hash = "sha256-ziPrdWwCjZN0vRmCMpa923wjfT8FVFLTDRz30VIW6WM=";
+    hash = "sha256-HWLPNv8/WZKG/2x3oyZrBNnhTfc9P84HjVGrnEx7rTo=";
   };
 
   buildInputs = [
