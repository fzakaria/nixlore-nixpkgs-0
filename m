From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.hell: unbreak
Date: Sun, 29 Mar 2026 22:46:41 +0000
Message-ID: <504836.patch.17caee69418e@nixpkgs.nixlore.dev>
In-Reply-To: <504836@nixpkgs.nixlore.dev>
References: <504836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504836/commits/17caee69418e62fa34ee185ba3ec764e4841ee5b
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/broken.yaml       | 1 -
 pkgs/development/haskell-modules/hackage-packages.nix           | 2 --
 2 files changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 60df5d516cc9..a2d80067cf0d 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -2720,7 +2720,6 @@ broken-packages:
   - helisp # failure in job https://hydra.nixos.org/build/233221194 at 2023-09-02
   - helium-overture # failure in job https://hydra.nixos.org/build/295094176 at 2025-04-22
   - helix # failure in job https://hydra.nixos.org/build/233254335 at 2023-09-02
-  - hell # failure in job https://hydra.nixos.org/build/295094172 at 2025-04-22
   - helm # failure in job https://hydra.nixos.org/build/233251620 at 2023-09-02
   - help-esb # failure in job https://hydra.nixos.org/build/233202622 at 2023-09-02
   - hemkay # failure in job https://hydra.nixos.org/build/233227889 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 5d0ac2a5aa6e..49f3bb329218 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -328766,9 +328766,7 @@ self: {
       ];
       description = "Haskell-based shell scripting language";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "hell";
-      broken = true;
     }
   ) { };
 
