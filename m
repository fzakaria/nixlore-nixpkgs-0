From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ocamlPackages.uring: remove pname usage in strings + fix changelog URL
Date: Tue, 26 May 2026 14:22:40 +0000
Message-ID: <524459.patch.f881e50d1776@nixpkgs.nixlore.dev>
In-Reply-To: <524459@nixpkgs.nixlore.dev>
References: <524459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524459/commits/f881e50d1776997409e7b6ffa0fe48078a898655
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/uring/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/uring/default.nix b/pkgs/development/ocaml-modules/uring/default.nix
index 8619c6ca7e44..d1d32f2cebe1 100644
--- a/pkgs/development/ocaml-modules/uring/default.nix
+++ b/pkgs/development/ocaml-modules/uring/default.nix
@@ -32,7 +32,7 @@ buildDunePackage rec {
   inherit (param) minimalOCamlVersion;
 
   src = fetchurl {
-    url = "https://github.com/ocaml-multicore/ocaml-${pname}/releases/download/v${version}/${pname}-${version}.tbz";
+    url = "https://github.com/ocaml-multicore/ocaml-uring/releases/download/v${version}/uring-${version}.tbz";
     inherit (param) hash;
   };
 
@@ -65,8 +65,8 @@ buildDunePackage rec {
   dontStrip = true;
 
   meta = {
-    homepage = "https://github.com/ocaml-multicore/ocaml-${pname}";
-    changelog = "https://github.com/ocaml-multicore/ocaml-${pname}/raw/v${version}/CHANGES.md";
+    homepage = "https://github.com/ocaml-multicore/ocaml-uring";
+    changelog = "https://raw.githubusercontent.com/ocaml-multicore/ocaml-uring/v${version}/CHANGES.md";
     description = "Bindings to io_uring for OCaml";
     license = with lib.licenses; [
       isc
