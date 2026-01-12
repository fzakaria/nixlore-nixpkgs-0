From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages_latest.colombe: 0.12.0 -> 0.12.1
Date: Mon, 12 Jan 2026 20:17:31 +0000
Message-ID: <479468.patch.fffc97abe27c@nixpkgs.nixlore.dev>
In-Reply-To: <479468@nixpkgs.nixlore.dev>
References: <479468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479468/commits/fffc97abe27c8c89d2c40e8e3d217e1e417e1b27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/colombe/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/colombe/default.nix b/pkgs/development/ocaml-modules/colombe/default.nix
index d0ed2b870e54..8b67fc6e21d3 100644
--- a/pkgs/development/ocaml-modules/colombe/default.nix
+++ b/pkgs/development/ocaml-modules/colombe/default.nix
@@ -12,14 +12,14 @@
 
 let
   pname = "colombe";
-  version = "0.12.0";
+  version = "0.12.1";
 in
 buildDunePackage {
   inherit pname version;
   minimalOCamlVersion = "4.03";
   src = fetchurl {
     url = "https://github.com/mirage/colombe/releases/download/v${version}/colombe-${version}.tbz";
-    hash = "sha256-9g9l0wTzlXtESNeoBxhjMxlX0bRFY19T2+PN1lZ7ojE=";
+    hash = "sha256-6LHsxHUe5zGuNvgcIpJjg17gmx4QrKiO4UDIZcTB2CM=";
   };
   propagatedBuildInputs = [
     angstrom
