From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/21] haskellPackages.nix-derivation: allow QuickCheck 2.16
Date: Sun, 17 May 2026 12:36:18 +0000
Message-ID: <521243.patch.90e108c71763@nixpkgs.nixlore.dev>
In-Reply-To: <521243@nixpkgs.nixlore.dev>
References: <521243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521243/commits/90e108c7176356b66436d64949bf9bc37b32ac3b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ccb33f5308f5..2d464fa2c01f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1528,6 +1528,10 @@ with haskellLib;
   # https://github.com/fizruk/http-api-data/issues/157
   http-api-data = doJailbreak super.http-api-data;
 
+  # 2026-05-17: allow QuickCheck 2.16
+  # https://github.com/Gabriella439/Haskell-Nix-Derivation-Library/issues/30
+  nix-derivation = doJailbreak super.nix-derivation;
+
   # chell-quickcheck doesn't work with QuickCheck >= 2.15 with no known fix yet
   # https://github.com/typeclasses/chell/issues/5
   system-filepath = dontCheck super.system-filepath;
