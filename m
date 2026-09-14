From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.http-mirage-client:_0.0.10_=E2=86=92_?= =?utf-8?q?0.0.11?=
Date: Mon, 14 Sep 2026 14:38:51 +0000
Message-ID: <563239.patch.d256df884e64@nixpkgs.nixlore.dev>
In-Reply-To: <563239@nixpkgs.nixlore.dev>
References: <563239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563239/commits/d256df884e64e5bc1948c4dafaddf1b80493905e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/http-mirage-client/default.nix            | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/http-mirage-client/default.nix b/pkgs/development/ocaml-modules/http-mirage-client/default.nix
index 4689be5ce7f0..e27c87c386a6 100644
--- a/pkgs/development/ocaml-modules/http-mirage-client/default.nix
+++ b/pkgs/development/ocaml-modules/http-mirage-client/default.nix
@@ -14,15 +14,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "http-mirage-client";
-  version = "0.0.10";
-
-  minimalOCamlVersion = "4.08";
+  version = "0.0.11";
 
   __darwinAllowLocalNetworking = true;
 
   src = fetchurl {
     url = "https://github.com/robur-coop/http-mirage-client/releases/download/v${finalAttrs.version}/http-mirage-client-${finalAttrs.version}.tbz";
-    hash = "sha256-AXEIH1TIAayD4LkFv0yGD8OYvcdC/AJnGudGlkjcWLY=";
+    hash = "sha256-sNl/GvHATfLKymy5f91GUJkyjOgjpYIouuFntIzE+CM=";
   };
 
   propagatedBuildInputs = [
