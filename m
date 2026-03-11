From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.iri: 1.1.0 -> 1.2.0
Date: Wed, 11 Mar 2026 00:49:50 +0000
Message-ID: <498685.patch.365964046ef0@nixpkgs.nixlore.dev>
In-Reply-To: <498685@nixpkgs.nixlore.dev>
References: <498685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498685/commits/365964046ef0baebd5a4ce83c6ca303cc82fde8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/iri/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/iri/default.nix b/pkgs/development/ocaml-modules/iri/default.nix
index 49dfc5d5b2b5..74c2481ddf8f 100644
--- a/pkgs/development/ocaml-modules/iri/default.nix
+++ b/pkgs/development/ocaml-modules/iri/default.nix
@@ -9,7 +9,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "iri";
-  version = "1.1.0";
+  version = "1.2.0";
 
   minimalOCamlVersion = "4.12";
 
@@ -18,7 +18,7 @@ buildDunePackage (finalAttrs: {
     owner = "zoggy";
     repo = "ocaml-iri";
     rev = finalAttrs.version;
-    hash = "sha256-fh5+0CWplDdGXCotZL2UzjOGil2LR4NppttaquO/ndE=";
+    hash = "sha256-+wBQBzRkN36T3zAQWmqq/VdhgLrCnbvOouEmVg37s/w=";
   };
 
   propagatedBuildInputs = [
