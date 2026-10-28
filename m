From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.jose:_0.10.0_=E2=86=92_0.11.0?=
Date: Wed, 28 Oct 2026 19:35:05 +0000
Message-ID: <580210.patch.2cd93c1d746e@nixpkgs.nixlore.dev>
In-Reply-To: <580210@nixpkgs.nixlore.dev>
References: <580210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580210/commits/2cd93c1d746e2cd94a5b9bcec1febf30ae16b5f6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cbb3a02b66c5e7ef25f808f86c116efda3f1c8df)
---
 pkgs/development/ocaml-modules/jose/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/jose/default.nix b/pkgs/development/ocaml-modules/jose/default.nix
index a32201228299..7e9ce5ddfefe 100644
--- a/pkgs/development/ocaml-modules/jose/default.nix
+++ b/pkgs/development/ocaml-modules/jose/default.nix
@@ -13,11 +13,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "jose";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchurl {
-    url = "https://github.com/ulrikstrid/ocaml-jose/releases/download/v${finalAttrs.version}/jose-${finalAttrs.version}.tbz";
-    hash = "sha256-F6Odq5JXTkAxdqV3HQusoF+9rvt4BZytslKnsIjJLI8=";
+    url = "https://github.com/ulrikstrid/ocaml-jose/releases/download/${finalAttrs.version}/jose-${finalAttrs.version}.tbz";
+    hash = "sha256-fg0HLIb5caJw7p1kL6TYzPLijhdoqlbrm3NvoUBBQXQ=";
   };
 
   propagatedBuildInputs = [
