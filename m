From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.gen_js_api: 1.1.5 -> 1.1.7
Date: Thu, 16 Oct 2025 13:28:39 +0000
Message-ID: <452596.patch.74f6535b79ce@nixpkgs.nixlore.dev>
In-Reply-To: <452596@nixpkgs.nixlore.dev>
References: <452596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452596/commits/74f6535b79ce0cd6bd6aba8073a97b04e20364d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/gen_js_api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/gen_js_api/default.nix b/pkgs/development/ocaml-modules/gen_js_api/default.nix
index aafae7b6ff9e..fd6ccf1d819d 100644
--- a/pkgs/development/ocaml-modules/gen_js_api/default.nix
+++ b/pkgs/development/ocaml-modules/gen_js_api/default.nix
@@ -11,13 +11,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "gen_js_api";
-  version = "1.1.5";
+  version = "1.1.7";
 
   src = fetchFromGitHub {
     owner = "LexiFi";
     repo = "gen_js_api";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-baK+/y0s08hHC8/+P7RKOboFnALQpndxBMuhI1WKf2o=";
+    sha256 = "sha256-84NeiaVR3aZZ7akIJnW3gqKWxR7tmJFqJBJOlj/19wY=";
   };
 
   minimalOCamlVersion = "4.11";
