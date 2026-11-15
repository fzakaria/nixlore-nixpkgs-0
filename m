From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] haskell.packages.ghc914.cabal-plan: jailbreak for base and containers bounds
Date: Sun, 15 Nov 2026 12:06:11 +0000
Message-ID: <588569.patch.9f96de40c8c7@nixpkgs.nixlore.dev>
In-Reply-To: <588569@nixpkgs.nixlore.dev>
References: <588569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588569/commits/9f96de40c8c7a95fe1cba801c1b7d8896db4ae70
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index c669ea85cc25..a37d13f33b91 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -181,6 +181,9 @@ with haskellLib;
   # https://github.com/obsidiansystems/dependent-map/issues/59
   dependent-map = doJailbreak super.dependent-map;
 
+  # 2026-11-15: base <4.22, containers <0.8
+  cabal-plan = doJailbreak super.cabal-plan;
+
   #
   # Test suite issues
   #
