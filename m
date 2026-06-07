From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delineate: 0.1.1 -> 0.1.2
Date: Sun, 07 Jun 2026 15:34:44 +0000
Message-ID: <529170.patch.cfc2d4c22e58@nixpkgs.nixlore.dev>
In-Reply-To: <529170@nixpkgs.nixlore.dev>
References: <529170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529170/commits/cfc2d4c22e583a245d6cfe09ce40e9ea5998fa33
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3c2f4fef323c44277ed52fedab12d4243b2b7917)
---
 pkgs/by-name/de/delineate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/delineate/package.nix b/pkgs/by-name/de/delineate/package.nix
index 25144bfc366f..7bdf8e5d48a6 100644
--- a/pkgs/by-name/de/delineate/package.nix
+++ b/pkgs/by-name/de/delineate/package.nix
@@ -39,18 +39,18 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "delineate";
-  version = "0.1.1";
+  version = "0.1.2";
 
   src = fetchFromGitHub {
     owner = "SeaDve";
     repo = "Delineate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rYA5TKHX3QJHcUhaTFDpcXQ6tdaG3MbX8buvzV0V5iY=";
+    hash = "sha256-6SYYDxzBzs6nSrPp9TPKnIYHdoZJklTr5K0DSFx7S0s=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-6XBg9kbIr5k+TMQ/TE/qsAA5rKIevU9M1m+jsPrqfYw=";
+    hash = "sha256-G7K3aeSBnKcJHOlQQIHd3Kzoe/ienFVycTWOKOSRhZc=";
   };
 
   # rename $out/src -> $out/opt
