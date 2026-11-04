From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coccinelle: 1.3.1 -> 1.3.3
Date: Wed, 04 Nov 2026 00:39:29 +0000
Message-ID: <582934.patch.50cd1de7e72a@nixpkgs.nixlore.dev>
In-Reply-To: <582934@nixpkgs.nixlore.dev>
References: <582934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582934/commits/50cd1de7e72a07d020b3a41f2d0d1f9a67077f21
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Stanley Chan <schan@lostsanctum.dev>
---
 pkgs/by-name/co/coccinelle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/coccinelle/package.nix b/pkgs/by-name/co/coccinelle/package.nix
index 1b54815ef1a3..71da9500aca0 100644
--- a/pkgs/by-name/co/coccinelle/package.nix
+++ b/pkgs/by-name/co/coccinelle/package.nix
@@ -12,13 +12,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "coccinelle";
-  version = "1.3.1";
+  version = "1.3.3";
 
   src = fetchFromGitHub {
     repo = "coccinelle";
     tag = finalAttrs.version;
     owner = "coccinelle";
-    hash = "sha256-ZNWuloXhAXWNNoVWLOuDbC3e6KNL7nzM2346tB04qXA=";
+    hash = "sha256-HXrdgqtMRxEmBW+7KW/VCvpNr4bJG0gcdiVPtPX0qps=";
   };
 
   nativeBuildInputs = with ocamlPackages; [
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = with ocamlPackages; [
-    ocaml_pcre
+    pcre2
     parmap
     pyml
     stdcompat
