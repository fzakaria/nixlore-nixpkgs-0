From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/51] haskell.packages.ghc910.ghc-exactprint: pin 1.10
Date: Sun, 24 May 2026 16:55:22 +0000
Message-ID: <523682.patch.4f5821131d59@nixpkgs.nixlore.dev>
In-Reply-To: <523682@nixpkgs.nixlore.dev>
References: <523682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523682/commits/4f5821131d59c280e5eb8460a5a236f5fa72f2b3
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was previously pinned via Stackage, but the update to Nightly
bumped the default to 1.12, which matches GHC 9.12.
---
 pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index c426ea732b3c..5d9fd9954077 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -70,6 +70,8 @@ in
   haddock-api = doDistribute self.haddock-api_2_29_1;
   haddock-library = doJailbreak (doDistribute self.haddock-library_1_11_0);
 
+  ghc-exactprint = doDistribute self.ghc-exactprint_1_10_0_0;
+
   # “Unfortunately we are unable to support GHC 9.10.”
   apply-refact = dontDistribute (markBroken super.apply-refact);
 
