From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.h1: 1.1.0 -> 1.1.1
Date: Wed, 02 Sep 2026 13:44:08 +0000
Message-ID: <559153.patch.e88cbb3867f9@nixpkgs.nixlore.dev>
In-Reply-To: <559153@nixpkgs.nixlore.dev>
References: <559153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559153/commits/e88cbb3867f9a7b6c68950dc0ddf12c4c212180e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/h1/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/h1/default.nix b/pkgs/development/ocaml-modules/h1/default.nix
index aad1f760a65b..888da0b22e15 100644
--- a/pkgs/development/ocaml-modules/h1/default.nix
+++ b/pkgs/development/ocaml-modules/h1/default.nix
@@ -8,7 +8,7 @@
   faraday,
   httpun-types,
   alcotest,
-  version ? "1.1.0",
+  version ? "1.1.1",
 }:
 
 buildDunePackage {
@@ -18,7 +18,7 @@ buildDunePackage {
 
   src = fetchurl {
     url = "https://github.com/robur-coop/ocaml-h1/releases/download/v${version}/h1-${version}.tbz";
-    hash = "sha256-LTBn7TgBY5IBSfvpFJ1b2mMLT0XjwQvnk77qBqB8bTw=";
+    hash = "sha256-K3hsBXZmlZqeBm8O58uEmvjknJX1UIRf+fG0gLzI4Zo=";
   };
 
   propagatedBuildInputs = [
