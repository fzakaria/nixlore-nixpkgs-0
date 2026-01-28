From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.amaranth-soc: 0.1a-unstable-2024-10-12 -> 0.1a-unstable-2026-01-28
Date: Wed, 28 Jan 2026 20:26:29 +0000
Message-ID: <484849.patch.1a400fcb3f43@nixpkgs.nixlore.dev>
In-Reply-To: <484849@nixpkgs.nixlore.dev>
References: <484849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484849/commits/1a400fcb3f434578ebe0c19e34c83c93553c4680
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/amaranth-soc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/amaranth-soc/default.nix b/pkgs/development/python-modules/amaranth-soc/default.nix
index 6107b35ae50c..0823af52f151 100644
--- a/pkgs/development/python-modules/amaranth-soc/default.nix
+++ b/pkgs/development/python-modules/amaranth-soc/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "amaranth-soc";
-  version = "0.1a-unstable-2024-10-12";
+  version = "0.1a-unstable-2026-01-28";
   pyproject = true;
   # from `pdm show`
   realVersion =
@@ -22,8 +22,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "amaranth-lang";
     repo = "amaranth-soc";
-    rev = "5c43cf58f15d9cd9c69ff83c97997708d386b2dc";
-    hash = "sha256-o9xjH/nmV7ovw6bQ6PaFGLcjz5gDGb+eQ9eGNRPnBV8=";
+    rev = "12a83ad650ae88fcc1b0821a4bb6f4bbf7e19707";
+    hash = "sha256-qW2Uie4E/PeIHjTCEnnZwBO3mv4UBMH+vlYK+fHFh+Q=";
   };
 
   build-system = [ pdm-backend ];
