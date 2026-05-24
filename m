From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/51] haskell.packages.ghc910.stack: fix eval
Date: Sun, 24 May 2026 16:55:23 +0000
Message-ID: <523682.patch.6e6ee420cc8f@nixpkgs.nixlore.dev>
In-Reply-To: <523682@nixpkgs.nixlore.dev>
References: <523682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523682/commits/6e6ee420cc8ff5dde175a9a3e8478a7c64a41142
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index 5d9fd9954077..fc2808621333 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -111,7 +111,7 @@ in
               ];
           in
           {
-            pantry = upgradeCabal ssuper.pantry_0_11_2;
+            pantry = upgradeCabal ssuper.pantry;
             rio-prettyprint = upgradeCabal ssuper.rio-prettyprint;
             hackage-security = upgradeCabal ssuper.hackage-security;
             hpack = upgradeCabal sself.hpack_0_39_1;
