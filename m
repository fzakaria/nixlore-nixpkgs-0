From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.uucd: 17.0.0 -> 18.0.0
Date: Sat, 19 Sep 2026 03:35:24 +0000
Message-ID: <564773.patch.f4a20924b414@nixpkgs.nixlore.dev>
In-Reply-To: <564773@nixpkgs.nixlore.dev>
References: <564773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564773/commits/f4a20924b414cd90ede7bc788b674878b7aa9927
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/uucd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/uucd/default.nix b/pkgs/development/ocaml-modules/uucd/default.nix
index b506fdf70e8d..1711c0505fc7 100644
--- a/pkgs/development/ocaml-modules/uucd/default.nix
+++ b/pkgs/development/ocaml-modules/uucd/default.nix
@@ -12,7 +12,7 @@
 let
   pname = "uucd";
   webpage = "https://erratique.ch/software/${pname}";
-  version = "17.0.0";
+  version = "18.0.0";
 in
 stdenv.mkDerivation {
   pname = "ocaml${ocaml.version}-${pname}";
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "${webpage}/releases/${pname}-${version}.tbz";
-    hash = "sha256-ifjEBUN+Lqw4W9FeoGX4XBjnxcJL15ukd+aSSDS8KC0=";
+    hash = "sha256-6HSF72EBD7VUAJ+PMrvFWxp7DF1p771LjM7JNRRfYHQ=";
   };
 
   nativeBuildInputs = [
