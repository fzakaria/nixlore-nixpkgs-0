From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskell.packages.ghc914.dependent-map: jailbreak
Date: Sat, 05 Sep 2026 13:50:57 +0000
Message-ID: <560211.patch.257e6594e1a7@nixpkgs.nixlore.dev>
In-Reply-To: <560211@nixpkgs.nixlore.dev>
References: <560211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560211/commits/257e6594e1a71c06b472566eac8b576b7c5ee87d
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index 3f48a6c8fd50..d7f318a00866 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -146,6 +146,10 @@ with haskellLib;
   # https://github.com/mitchellwrosen/tasty-hspec/pull/38
   tasty-hspec = doJailbreak super.tasty-hspec;
 
+  # 2026-09-05: containers <0.8
+  # https://github.com/obsidiansystems/dependent-map/issues/59
+  dependent-map = doJailbreak super.dependent-map;
+
   #
   # Test suite issues
   #
