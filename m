From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.dap: 1.0.6 -> 1.1.0
Date: Thu, 09 Jul 2026 04:07:00 +0000
Message-ID: <539816.patch.04824a6c8709@nixpkgs.nixlore.dev>
In-Reply-To: <539816@nixpkgs.nixlore.dev>
References: <539816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539816/commits/04824a6c8709467e5986d42ea04da1f18f226670
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/dap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/dap/default.nix b/pkgs/development/ocaml-modules/dap/default.nix
index 3d549e5a7a4f..b248ce128b83 100644
--- a/pkgs/development/ocaml-modules/dap/default.nix
+++ b/pkgs/development/ocaml-modules/dap/default.nix
@@ -14,11 +14,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "dap";
-  version = "1.0.6";
+  version = "1.1.0";
   duneVersion = "3";
   src = fetchurl {
     url = "https://github.com/hackwaly/ocaml-dap/releases/download/${finalAttrs.version}/dap-${finalAttrs.version}.tbz";
-    sha256 = "1zq0f8429m38a4x3h9n3rv7n1vsfjbs72pfi5902a89qwyilkcp0";
+    sha256 = "sha256-C0ze8uxhuY9ztoamy5zejd4UQECX9SqTZ8VfFmdEFxI=";
   };
 
   minimalOCamlVersion = "4.08";
