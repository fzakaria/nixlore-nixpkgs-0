From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] haskellPackages.zinza: update jailbreak comment
Date: Mon, 22 Sep 2025 12:33:37 +0000
Message-ID: <445213.patch.7fca2079a8c1@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213/commits/7fca2079a8c1a5c1a75a2b72162aa7c13eb02e06
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e70f59986c01..6e3a25801d97 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3014,8 +3014,8 @@ with haskellLib;
     hash = "sha256-JxraFWzErJT4EhELa3PWBGHaLT9OLgEPNSnxwpdpHd0=";
   }) (doJailbreak super.argon2); # Unmaintained
 
-  # 2024-07-09: zinza has bumped their QuickCheck and tasty dependencies beyond stackage lts.
-  # Can possibly be removed once QuickCheck >= 2.15 and tasty >= 1.5
+  # 2025-10-02: Too strict upper bound on tasty-quickcheck (<0.11)
+  # https://github.com/phadej/zinza/pull/28
   zinza = dontCheck super.zinza;
 
   pdftotext = overrideCabal (drv: {
