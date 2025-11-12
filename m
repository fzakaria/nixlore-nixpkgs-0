From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.tsdl: 1.1.0 -> 1.2.0
Date: Wed, 12 Nov 2025 00:53:48 +0000
Message-ID: <460819.patch.ca43c97bd977@nixpkgs.nixlore.dev>
In-Reply-To: <460819@nixpkgs.nixlore.dev>
References: <460819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460819/commits/ca43c97bd97738e82c7fea43529e19c3bec4b50f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/tsdl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/tsdl/default.nix b/pkgs/development/ocaml-modules/tsdl/default.nix
index b1de7d37ea6f..fcef54a3e94f 100644
--- a/pkgs/development/ocaml-modules/tsdl/default.nix
+++ b/pkgs/development/ocaml-modules/tsdl/default.nix
@@ -15,7 +15,7 @@
 
 let
   pname = "tsdl";
-  version = "1.1.0";
+  version = "1.2.0";
   webpage = "https://erratique.ch/software/${pname}";
 in
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "${webpage}/releases/${pname}-${version}.tbz";
-    hash = "sha256-ZN4+trqesU1IREKcwm1Ro37jszKG8XcVigoE4BdGhzs=";
+    hash = "sha256-IhB/qCh6KVfTQNFoTdxmSRRd6uMq/9OpdGvx6uqliAY=";
   };
 
   strictDeps = true;
