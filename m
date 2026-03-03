From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.hell: mark unbroken
Date: Tue, 03 Mar 2026 17:44:55 +0000
Message-ID: <496285.patch.438acd10c551@nixpkgs.nixlore.dev>
In-Reply-To: <496285@nixpkgs.nixlore.dev>
References: <496285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496285/commits/438acd10c551af49af9c0f1f3be2f07adeade96e
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/chrisdone/hell/discussions/112.

Co-authored-by: sternenseemann <sternenseemann@systemli.org>
---
 .../haskell-modules/configuration-hackage2nix/broken.yaml       | 1 -
 pkgs/development/haskell-modules/hackage-packages.nix           | 2 --
 2 files changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index fa86c37165ff..8c8a7ccd53a2 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -2705,7 +2705,6 @@ broken-packages:
   - helisp # failure in job https://hydra.nixos.org/build/233221194 at 2023-09-02
   - helium-overture # failure in job https://hydra.nixos.org/build/295094176 at 2025-04-22
   - helix # failure in job https://hydra.nixos.org/build/233254335 at 2023-09-02
-  - hell # failure in job https://hydra.nixos.org/build/295094172 at 2025-04-22
   - helm # failure in job https://hydra.nixos.org/build/233251620 at 2023-09-02
   - help-esb # failure in job https://hydra.nixos.org/build/233202622 at 2023-09-02
   - hemkay # failure in job https://hydra.nixos.org/build/233227889 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index b7b9353f9ea8..4d89c2c17ade 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -325316,9 +325316,7 @@ self: {
       ];
       description = "Haskell-based shell scripting language";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "hell";
-      broken = true;
     }
   ) { };
 
