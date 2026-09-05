From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] haskellPackages.hasql-notifications: remove non-functional pin
Date: Sat, 05 Sep 2026 16:27:43 +0000
Message-ID: <560252.patch.abb4be61e63d@nixpkgs.nixlore.dev>
In-Reply-To: <560252@nixpkgs.nixlore.dev>
References: <560252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560252/commits/abb4be61e63de9860bab1965bb19f7b6776ee0ec
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unclear to me why this doesn't cause any changes in
hackage-packages.nix, but it certainly doesn't have any effect - we have
been building 0.2.5.0 before as well, and just fine.
---
 .../haskell-modules/configuration-hackage2nix/main.yaml         | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 58947bc19626..e9d36f92948e 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -31,8 +31,6 @@ default-package-overrides:
   - egison-pattern-src-th-mode < 0.2.2
   # 2026-06-29: needs to match futhark-0.26.3
   - futhark-manifest == 1.8.0.0
-  # 2026-01-30: Needs to match hasql from Stackage LTS 24
-  - hasql-notifications < 0.2.5.0
   # 2026-07-19: ghcide/haskell-debugger don't yet support hie-bios 0.20
   - hie-bios < 0.20
   # 2025-09-13: hnix 0.17.0 doesn't support hnix-store-core >= 0.8
