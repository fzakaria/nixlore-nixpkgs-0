From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocaml-version: 4.1.5 -> 4.1.6
Date: Sat, 14 Nov 2026 16:01:26 +0000
Message-ID: <588249.patch.6b40f0acb54a@nixpkgs.nixlore.dev>
In-Reply-To: <588249@nixpkgs.nixlore.dev>
References: <588249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588249/commits/6b40f0acb54a4650ec5f2a0f6900d4a13f439a7c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocaml-version/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-version/default.nix b/pkgs/development/ocaml-modules/ocaml-version/default.nix
index 70bea0dedda3..2e963b7d4bf8 100644
--- a/pkgs/development/ocaml-modules/ocaml-version/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-version/default.nix
@@ -7,11 +7,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "ocaml-version";
-  version = "4.1.5";
+  version = "4.1.6";
 
   src = fetchurl {
     url = "https://github.com/ocurrent/ocaml-version/releases/download/v${finalAttrs.version}/ocaml-version-${finalAttrs.version}.tbz";
-    hash = "sha256-mDfpofgPZZfgI+PdZbTcC/jxFFIHDA5rPQPux1533IU=";
+    hash = "sha256-2nUw596/eC09M3AUvcLT8naQ52kUGkvrrqID9LFXyZ8=";
   };
 
   checkInputs = [ alcotest ];
