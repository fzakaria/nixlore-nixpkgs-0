From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages_latest.postgresql: 5.2.0 -> 5.3.2
Date: Mon, 12 Jan 2026 20:13:24 +0000
Message-ID: <479466.patch.0fc43fa2caf8@nixpkgs.nixlore.dev>
In-Reply-To: <479466@nixpkgs.nixlore.dev>
References: <479466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479466/commits/0fc43fa2caf8fbfbac636472ed251216605e8320
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/postgresql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/postgresql/default.nix b/pkgs/development/ocaml-modules/postgresql/default.nix
index 8c71a2321e3d..d27a97adb58a 100644
--- a/pkgs/development/ocaml-modules/postgresql/default.nix
+++ b/pkgs/development/ocaml-modules/postgresql/default.nix
@@ -9,13 +9,13 @@
 
 buildDunePackage rec {
   pname = "postgresql";
-  version = "5.2.0";
+  version = "5.3.2";
 
   minimalOCamlVersion = "4.12";
 
   src = fetchurl {
     url = "https://github.com/mmottl/postgresql-ocaml/releases/download/${version}/postgresql-${version}.tbz";
-    hash = "sha256-uU/K7hvQljGnUzClPRdod32tpVAGd/sGqh3NqIygJ4A=";
+    hash = "sha256-HEfSJ3L4k4/yPXNQV12I/yo88NHzmIFi97uAe8yxV68=";
   };
 
   nativeBuildInputs = [ pkg-config ];
