From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] haskellPackages.brillo*: drop obsolete overrides
Date: Sun, 15 Mar 2026 12:55:32 +0000
Message-ID: <500056.patch.e8830daad376@nixpkgs.nixlore.dev>
In-Reply-To: <500056@nixpkgs.nixlore.dev>
References: <500056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500056/commits/e8830daad376d34951e9f286ebde5ef55812e4fd
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 6882e7343112..c0826bfa8963 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3151,12 +3151,6 @@ with haskellLib;
   # 2025-04-13: jailbreak to allow hedgehog >= 1.5
   hw-bits = warnAfterVersion "0.7.2.2" (doJailbreak super.hw-bits);
 
-  # 2025-04-23: jailbreak to allow bytestring >= 0.12
-  brillo-rendering = warnAfterVersion "1.13.3" (doJailbreak super.brillo-rendering);
-  brillo-examples = warnAfterVersion "1.13.3" (doJailbreak super.brillo-examples);
-  brillo-juicy = warnAfterVersion "0.2.4" (doJailbreak super.brillo-juicy);
-  brillo = warnAfterVersion "1.13.3" (doJailbreak super.brillo);
-
   monad-bayes =
     # Floating point precision issues. Test suite is only checked on x86_64.
     # https://github.com/tweag/monad-bayes/issues/368
