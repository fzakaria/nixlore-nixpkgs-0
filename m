From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskellPackages.psqueues: drop override
Date: Sat, 30 May 2026 10:37:28 +0000
Message-ID: <525905.patch.39ad1cb0215e@nixpkgs.nixlore.dev>
In-Reply-To: <525905@nixpkgs.nixlore.dev>
References: <525905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525905/commits/39ad1cb0215e57e268263b0d023d64938b87d4e0
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in a new revision on the latest hackage bump.
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 373434be600b..8e24537eb072 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1514,10 +1514,6 @@ with haskellLib;
   # https://github.com/pcapriotti/optparse-applicative/issues/516
   optparse-applicative = doJailbreak super.optparse-applicative;
 
-  # 2026-05-17: allow QuickCheck 2.16
-  # https://github.com/jaspervdj/psqueues/issues/67
-  psqueues = doJailbreak super.psqueues;
-
   # 2026-05-17: allow QuickCheck 2.16
   # https://github.com/fizruk/http-api-data/issues/157
   http-api-data = doJailbreak super.http-api-data;
