From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.jsont: 0.2.0 -> 0.3.0
Date: Sat, 15 Aug 2026 12:48:17 +0000
Message-ID: <552968.patch.6b4f2f7a4d15@nixpkgs.nixlore.dev>
In-Reply-To: <552968@nixpkgs.nixlore.dev>
References: <552968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552968/commits/6b4f2f7a4d15e63f39d051d464b679264120dfce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/jsont/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/jsont/default.nix b/pkgs/development/ocaml-modules/jsont/default.nix
index 70a88865a76d..b4ebf6925ba1 100644
--- a/pkgs/development/ocaml-modules/jsont/default.nix
+++ b/pkgs/development/ocaml-modules/jsont/default.nix
@@ -13,13 +13,13 @@
 
 buildTopkgPackage rec {
   pname = "jsont";
-  version = "0.2.0";
+  version = "0.3.0";
 
   minimalOCamlVersion = "4.14.0";
 
   src = fetchzip {
     url = "https://erratique.ch/software/jsont/releases/jsont-${version}.tbz";
-    hash = "sha256-dXHl+bLuIrlrQ5Np37+uVuETFBb3j8XeDVEK9izoQFk=";
+    hash = "sha256-Gojblihb+So/0KpQHbIWuE33Ir2a4w5DdY+F3S9+qBk=";
   };
 
   buildInputs = lib.optional withCmdliner cmdliner;
