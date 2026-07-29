From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml-crunch: 4.0.0 -> 4.1.0
Date: Wed, 29 Jul 2026 14:30:01 +0000
Message-ID: <547107.patch.47e0997d6611@nixpkgs.nixlore.dev>
In-Reply-To: <547107@nixpkgs.nixlore.dev>
References: <547107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547107/commits/47e0997d661173f973c42d5e9974f559f79fe7f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/crunch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/crunch/default.nix b/pkgs/development/tools/ocaml/crunch/default.nix
index 959a5c0b02f2..0bd150321f0a 100644
--- a/pkgs/development/tools/ocaml/crunch/default.nix
+++ b/pkgs/development/tools/ocaml/crunch/default.nix
@@ -10,13 +10,13 @@
 buildDunePackage rec {
 
   pname = "crunch";
-  version = "4.0.0";
+  version = "4.1.0";
 
   minimalOCamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/mirage/ocaml-crunch/releases/download/v${version}/crunch-${version}.tbz";
-    sha256 = "sha256-k5uNESntbGNMsPnMxvbUSqFwPNBc5gkfLuKgFilEuJs=";
+    sha256 = "sha256-t3ddb7bmCUqMMf2/ISdQHZntjO6sQCcQVd1Sx5o+F+c=";
   };
 
   buildInputs = [ cmdliner ];
