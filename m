From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] haskell.packages.ghc98.megaparsec: fix eval
Date: Thu, 31 Jul 2025 10:48:38 +0000
Message-ID: <429810.patch.3ae41ba4ad9a@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/3ae41ba4ad9a91c70c08c0a0f68596002d957e8f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Megaparsec 9.7.0 is now the default anyway.
---
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 29f43a957046..89326b251a6e 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -70,7 +70,6 @@ in
   #
   # Version upgrades
   #
-  megaparsec = doDistribute self.megaparsec_9_7_0;
   ghc-tags = self.ghc-tags_1_8;
 
   #
