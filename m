From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.h1: 1.1.1 -> 1.1.2
Date: Sat, 07 Nov 2026 14:33:32 +0000
Message-ID: <584514.patch.2b5d817fb021@nixpkgs.nixlore.dev>
In-Reply-To: <584514@nixpkgs.nixlore.dev>
References: <584514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584514/commits/2b5d817fb02137306f2562242d37ffaced03dabf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/h1/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/h1/default.nix b/pkgs/development/ocaml-modules/h1/default.nix
index 888da0b22e15..7ec4d8a24455 100644
--- a/pkgs/development/ocaml-modules/h1/default.nix
+++ b/pkgs/development/ocaml-modules/h1/default.nix
@@ -8,7 +8,7 @@
   faraday,
   httpun-types,
   alcotest,
-  version ? "1.1.1",
+  version ? "1.1.2",
 }:
 
 buildDunePackage {
@@ -18,7 +18,7 @@ buildDunePackage {
 
   src = fetchurl {
     url = "https://github.com/robur-coop/ocaml-h1/releases/download/v${version}/h1-${version}.tbz";
-    hash = "sha256-K3hsBXZmlZqeBm8O58uEmvjknJX1UIRf+fG0gLzI4Zo=";
+    hash = "sha256-3wI9JIPGMSuiulnpjZ0BFgByZblv/sN8rCMO4Z8K45M=";
   };
 
   propagatedBuildInputs = [
