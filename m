From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] haskellPackages.spago: clarify that it won't be released to hackage
Date: Mon, 22 Sep 2025 00:58:09 +0000
Message-ID: <445108.patch.82f45be04832@nixpkgs.nixlore.dev>
In-Reply-To: <445108@nixpkgs.nixlore.dev>
References: <445108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445108/commits/82f45be04832fe4d697e8ac109af80c6a3dae332
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/non-hackage-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
index 8ec923735250..d13f5d6b8c96 100644
--- a/pkgs/development/haskell-modules/non-hackage-packages.nix
+++ b/pkgs/development/haskell-modules/non-hackage-packages.nix
@@ -45,8 +45,8 @@ self: super:
   # https://github.com/channable/vaultenv/issues/1 krank:ignore-line
   vaultenv = self.callPackage ../tools/haskell/vaultenv { };
 
-  # spago is not released to Hackage.
-  # https://github.com/spacchetti/spago/issues/512
+  # spago(-legacy) won't be released to Hackage:
+  # https://github.com/spacchetti/spago/issues/512 krank:ignore-line
   spago = self.callPackage ../tools/purescript/spago/spago.nix { };
 
   # Unofficial fork until PRs are merged https://github.com/pcapriotti/optparse-applicative/pulls/roberth
