From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.alcotest:_1.10.0_=E2=86=92_1.10.2?=
Date: Sat, 21 Nov 2026 13:52:11 +0000
Message-ID: <591326.patch.22e7438c80f6@nixpkgs.nixlore.dev>
In-Reply-To: <591326@nixpkgs.nixlore.dev>
References: <591326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591326/commits/22e7438c80f6f9643722e6eb32850ae14a30084f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/alcotest/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/alcotest/default.nix b/pkgs/development/ocaml-modules/alcotest/default.nix
index 10fe5af37fb8..eb4f1d7b8ce2 100644
--- a/pkgs/development/ocaml-modules/alcotest/default.nix
+++ b/pkgs/development/ocaml-modules/alcotest/default.nix
@@ -14,13 +14,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "alcotest";
-  version = if lib.versionAtLeast ocaml.version "4.14" then "1.10.0" else "1.9.1";
+  version = if lib.versionAtLeast ocaml.version "4.14" then "1.10.2" else "1.9.1";
 
   src = fetchurl {
     url = "https://github.com/mirage/alcotest/releases/download/${finalAttrs.version}/alcotest-${finalAttrs.version}.tbz";
     hash =
       {
-        "1.10.0" = "sha256-5B9Zs9rquSfatrvstoXt9myHKYjzcmhWgHmpvfwxSXw=";
+        "1.10.2" = "sha256-bg2ogo+/aCbeC3gt/jLEX5/uekTx1iV8aX0M+Sz+zTY=";
         "1.9.1" = "sha256-HinDtB1DKQYhBbcj39o6/4a4zvXnx1ANDkkfxf145II=";
       }
       ."${finalAttrs.version}";
