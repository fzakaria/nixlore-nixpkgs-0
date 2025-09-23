From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.postgresql: 5.2.0 -> 5.4.0
Date: Tue, 23 Sep 2025 19:41:05 +0000
Message-ID: <445627.patch.93ae60627429@nixpkgs.nixlore.dev>
In-Reply-To: <445627@nixpkgs.nixlore.dev>
References: <445627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445627/commits/93ae60627429657de1629f58994cbe514346eeb6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/postgresql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/postgresql/default.nix b/pkgs/development/ocaml-modules/postgresql/default.nix
index 8c71a2321e3d..7593dc339548 100644
--- a/pkgs/development/ocaml-modules/postgresql/default.nix
+++ b/pkgs/development/ocaml-modules/postgresql/default.nix
@@ -9,13 +9,13 @@
 
 buildDunePackage rec {
   pname = "postgresql";
-  version = "5.2.0";
+  version = "5.4.0";
 
   minimalOCamlVersion = "4.12";
 
   src = fetchurl {
     url = "https://github.com/mmottl/postgresql-ocaml/releases/download/${version}/postgresql-${version}.tbz";
-    hash = "sha256-uU/K7hvQljGnUzClPRdod32tpVAGd/sGqh3NqIygJ4A=";
+    hash = "sha256-zkJIvpsJpqBKa6Ce9gCcaZ7pluyaK6V1W8JS5QRfxsA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
