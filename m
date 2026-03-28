From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.tsdl: 1.2.0 -> 1.3.0
Date: Sat, 28 Mar 2026 12:40:41 +0000
Message-ID: <504360.patch.b14d261036cd@nixpkgs.nixlore.dev>
In-Reply-To: <504360@nixpkgs.nixlore.dev>
References: <504360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504360/commits/b14d261036cdf72218a17db820678cd4be9114c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/tsdl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/tsdl/default.nix b/pkgs/development/ocaml-modules/tsdl/default.nix
index fcef54a3e94f..60f74f20c5f7 100644
--- a/pkgs/development/ocaml-modules/tsdl/default.nix
+++ b/pkgs/development/ocaml-modules/tsdl/default.nix
@@ -15,7 +15,7 @@
 
 let
   pname = "tsdl";
-  version = "1.2.0";
+  version = "1.3.0";
   webpage = "https://erratique.ch/software/${pname}";
 in
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "${webpage}/releases/${pname}-${version}.tbz";
-    hash = "sha256-IhB/qCh6KVfTQNFoTdxmSRRd6uMq/9OpdGvx6uqliAY=";
+    hash = "sha256-2MW+mc3fDgzx1zxIb6kkow+A370M60lgyJJ7z6Wxq2o=";
   };
 
   strictDeps = true;
