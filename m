From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itgmaniaPackages.itg3encore: 0-unstable-2026-07-07 -> 0-unstable-2026-07-18
Date: Sun, 19 Jul 2026 10:27:15 +0000
Message-ID: <543475.patch.c7e79ad44017@nixpkgs.nixlore.dev>
In-Reply-To: <543475@nixpkgs.nixlore.dev>
References: <543475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543475/commits/c7e79ad440177f5c7d359267fec8aeee142ae203
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itgmania/themes/itg3encore.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/it/itgmania/themes/itg3encore.nix b/pkgs/by-name/it/itgmania/themes/itg3encore.nix
index 8408bd76f058..6c25efbd5afa 100644
--- a/pkgs/by-name/it/itgmania/themes/itg3encore.nix
+++ b/pkgs/by-name/it/itgmania/themes/itg3encore.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "itg3encore";
-  version = "0-unstable-2026-07-07";
+  version = "0-unstable-2026-07-18";
 
   src = fetchFromGitHub {
     owner = "DarkBahamut162";
     repo = "itg3encore";
-    rev = "3293fba56b1559f56209fe53574d7d0099e4a74a";
-    hash = "sha256-fFPfYipPbgN1F00m1IO2ef/pqnJfN2TrPE4AUpTTUjc=";
+    rev = "25185e67dd0706a2e5e83ad0e26aca6359d694fe";
+    hash = "sha256-l+GPcqW7p3aYeaDUyOCMnZGfLkjljNB5KhMiLlG88ik=";
   };
 
   postInstall = ''
