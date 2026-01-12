From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages_latest.bitstring: 4.1.1 -> 5.0.1
Date: Mon, 12 Jan 2026 19:47:47 +0000
Message-ID: <479459.patch.3bab51a137b4@nixpkgs.nixlore.dev>
In-Reply-To: <479459@nixpkgs.nixlore.dev>
References: <479459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479459/commits/3bab51a137b4680b572682f940ca0905865379b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/bitstring/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/bitstring/default.nix b/pkgs/development/ocaml-modules/bitstring/default.nix
index 106edfd31864..ab4912bece73 100644
--- a/pkgs/development/ocaml-modules/bitstring/default.nix
+++ b/pkgs/development/ocaml-modules/bitstring/default.nix
@@ -7,7 +7,7 @@
 
 buildDunePackage rec {
   pname = "bitstring";
-  version = "4.1.1";
+  version = "5.0.1";
 
   duneVersion = "3";
 
@@ -15,7 +15,7 @@ buildDunePackage rec {
     owner = "xguerin";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-eO7/S9PoMybZPnQQ+q9qbqKpYO4Foc9OjW4uiwwNds8=";
+    sha256 = "sha256-gnp0Ypjo45cD6OGs+U6cr1TfM4kFEmw9fFNEa0BIZ/I=";
   };
 
   propagatedBuildInputs = [ stdlib-shims ];
