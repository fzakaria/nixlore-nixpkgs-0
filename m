From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] haskell-timezone-olson: jailbreak for ghc-9.12.x to allow latest time library
Date: Wed, 23 Jul 2025 11:57:31 +0000
Message-ID: <427726.patch.e8aeb9212e9d@nixpkgs.nixlore.dev>
In-Reply-To: <427726@nixpkgs.nixlore.dev>
References: <427726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427726/commits/e8aeb9212e9de39ae736f65858e92581d5f8698a
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 18ecfe7ac7c3..2680d218506b 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -115,6 +115,7 @@ with haskellLib;
     self.HUnit
   ] super.ghc-exactprint_1_12_0_0;
   timezone-series = doJailbreak super.timezone-series; # time <1.14
+  timezone-olson = doJailbreak super.timezone-olson; # time <1.14
   cabal-plan = doJailbreak super.cabal-plan; # base <4.21
   dbus = doJailbreak super.dbus; # template-haskell <2.23
 
