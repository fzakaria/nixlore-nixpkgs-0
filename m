From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mirage-nat: 3.0.2 -> 3.1.0
Date: Wed, 05 Aug 2026 13:49:02 +0000
Message-ID: <549535.patch.83f5439e5fda@nixpkgs.nixlore.dev>
In-Reply-To: <549535@nixpkgs.nixlore.dev>
References: <549535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549535/commits/83f5439e5fdaa3d3dbc827f473407583624f737f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mirage-nat/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mirage-nat/default.nix b/pkgs/development/ocaml-modules/mirage-nat/default.nix
index a4512ab3a48a..8d36da26199d 100644
--- a/pkgs/development/ocaml-modules/mirage-nat/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-nat/default.nix
@@ -14,13 +14,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "mirage-nat";
-  version = "3.0.2";
-
-  minimalOCamlVersion = "4.08";
+  version = "3.1.0";
 
   src = fetchurl {
     url = "https://github.com/mirage/mirage-nat/releases/download/v${finalAttrs.version}/mirage-nat-${finalAttrs.version}.tbz";
-    hash = "sha256-Z1g3qb26x/S6asYv6roTW77r41SHy7OGN7MoZJ/E8Is=";
+    hash = "sha256-u1jSVMdV9bfcfbetN+zwRUWlMSgcpjEBvJlAyDZCrvA=";
   };
 
   propagatedBuildInputs = [
