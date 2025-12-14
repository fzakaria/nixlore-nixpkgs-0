From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] optnix: 0.3.0 -> 0.3.1
Date: Sun, 14 Dec 2025 09:55:38 +0000
Message-ID: <470673.patch.35ac3d59c758@nixpkgs.nixlore.dev>
In-Reply-To: <470673@nixpkgs.nixlore.dev>
References: <470673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470673/commits/35ac3d59c758d1098ef5ac8b292298fa1a6a14ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/optnix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/optnix/package.nix b/pkgs/by-name/op/optnix/package.nix
index 7bb7cd1408a5..42c7c24a4a7a 100644
--- a/pkgs/by-name/op/optnix/package.nix
+++ b/pkgs/by-name/op/optnix/package.nix
@@ -9,12 +9,12 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "optnix";
-  version = "0.3.0";
+  version = "0.3.1";
   src = fetchFromSourcehut {
     owner = "~watersucks";
     repo = "optnix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kPCRCnjuKZd6RE5pkQJMYWpexnMyhUy9jrBFSztkiLM=";
+    hash = "sha256-fjEtC0GlTsxS6cMNJgaXkI5ik8fZPoPFy43XLIEUUPI=";
   };
 
   vendorHash = "sha256-g/H91PiHWSRRQOkaobw2wAYX/07DFxWTCTlKzf7BT1Y=";
