From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.alcobar:_0.3.1_=E2=86=92_0.3.2?=
Date: Fri, 31 Jul 2026 02:34:49 +0000
Message-ID: <547614.patch.cce752308396@nixpkgs.nixlore.dev>
In-Reply-To: <547614@nixpkgs.nixlore.dev>
References: <547614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547614/commits/cce752308396af0f9f1835631665311ff751df92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/alcobar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/alcobar/default.nix b/pkgs/development/ocaml-modules/alcobar/default.nix
index fa91d72dacd8..03f6ccfdd54d 100644
--- a/pkgs/development/ocaml-modules/alcobar/default.nix
+++ b/pkgs/development/ocaml-modules/alcobar/default.nix
@@ -15,13 +15,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "alcobar";
-  version = "0.3.1";
+  version = "0.3.2";
   minimalOCamlVersion = "4.10";
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://github.com/samoht/alcobar/releases/download/v${finalAttrs.version}/alcobar-${finalAttrs.version}.tbz";
-    hash = "sha256-V2UnvLrtf+XXkp7uFlrIpxg6+fZqwhCS/J7C3Nw+eVU=";
+    hash = "sha256-GUJggepuCBkuo564L9ydusZ0DOwOCTlhBI4ze/ntZ+k=";
   };
 
   propagatedBuildInputs = [
