From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.biotk: 0.3 -> 0.4
Date: Sat, 28 Feb 2026 19:31:05 +0000
Message-ID: <495285.patch.9414d6ed9b41@nixpkgs.nixlore.dev>
In-Reply-To: <495285@nixpkgs.nixlore.dev>
References: <495285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495285/commits/9414d6ed9b4120a527c3a180f2ad72e4d70d79a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/biotk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/biotk/default.nix b/pkgs/development/ocaml-modules/biotk/default.nix
index 991cc0d35c5d..60c5f790532a 100644
--- a/pkgs/development/ocaml-modules/biotk/default.nix
+++ b/pkgs/development/ocaml-modules/biotk/default.nix
@@ -21,13 +21,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "biotk";
-  version = "0.3";
+  version = "0.4";
 
   minimalOCamlVersion = "4.13";
 
   src = fetchurl {
     url = "https://github.com/pveber/biotk/releases/download/v${finalAttrs.version}/biotk-${finalAttrs.version}.tbz";
-    hash = "sha256-9eRd3qYteUxu/xNEUER/DHodr6cTCuPtSKr38x32gig=";
+    hash = "sha256-+yijCw1M+7qzoJyMm6NCW74M64lZgGD3Zmtp0NNT7gI=";
   };
 
   nativeBuildInputs = [ ocaml-crunch ];
