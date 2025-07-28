From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] haskell.packages.ghc910.cabal-install-parsers: rm obsolete override
Date: Mon, 28 Jul 2025 23:02:01 +0000
Message-ID: <429212.patch.918f972a7a89@nixpkgs.nixlore.dev>
In-Reply-To: <429212@nixpkgs.nixlore.dev>
References: <429212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429212/commits/918f972a7a89bd87d41e08dfed04e52806d1df71
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index 40351fcd3635..83496e244308 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -97,10 +97,6 @@ in
   #
   # Jailbreaks
   #
-  # 2025-04-09: base <4.20, containers <0.7, filepath <1.5, Cabal-syntax <3.11
-  cabal-install-parsers =
-    assert super.cabal-install-parsers.version == "0.6.1.1";
-    doJailbreak super.cabal-install-parsers;
   floskell = doJailbreak super.floskell; # base <4.20
   # 2025-04-09: filepath <1.5
   haddock-library =
