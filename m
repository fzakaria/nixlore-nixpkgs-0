From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.optint: 0.3.0 -> 0.3.1
Date: Wed, 11 Nov 2026 13:52:06 +0000
Message-ID: <586730.patch.592fc10359f6@nixpkgs.nixlore.dev>
In-Reply-To: <586730@nixpkgs.nixlore.dev>
References: <586730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586730/commits/592fc10359f694d778fe92627b4e948a413d746d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/optint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/optint/default.nix b/pkgs/development/ocaml-modules/optint/default.nix
index 732b2817a6da..89687b106eb2 100644
--- a/pkgs/development/ocaml-modules/optint/default.nix
+++ b/pkgs/development/ocaml-modules/optint/default.nix
@@ -6,11 +6,11 @@
 
 buildDunePackage (finalAttrs: {
   minimalOCamlVersion = "4.07";
-  version = "0.3.0";
+  version = "0.3.1";
   pname = "optint";
   src = fetchurl {
     url = "https://github.com/mirage/optint/releases/download/v${finalAttrs.version}/optint-${finalAttrs.version}.tbz";
-    hash = "sha256-KVz/LBNLA4WxO6gdUAXZ+EG6QNSlAq7RDJl/I57xFHs=";
+    hash = "sha256-4M2YHcSzUYEpvuRgy13FLGFCzwS5w3MD0pJWCBrprVo=";
   };
 
   meta = {
