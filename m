From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] haskell-dbus: jailbreak for ghc-9.12.x to allow latest template-haskell library
Date: Wed, 23 Jul 2025 11:57:30 +0000
Message-ID: <427726.patch.0880b2e13cd9@nixpkgs.nixlore.dev>
In-Reply-To: <427726@nixpkgs.nixlore.dev>
References: <427726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427726/commits/0880b2e13cd95a50cae79d1eb8d2475d69f1e352
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 7d5f07f61fbe..18ecfe7ac7c3 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -116,6 +116,7 @@ with haskellLib;
   ] super.ghc-exactprint_1_12_0_0;
   timezone-series = doJailbreak super.timezone-series; # time <1.14
   cabal-plan = doJailbreak super.cabal-plan; # base <4.21
+  dbus = doJailbreak super.dbus; # template-haskell <2.23
 
   #
   # Test suite issues
