From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] haskellPackages.*: drop dschrempf from some of their packages
Date: Tue, 18 Aug 2026 08:31:48 +0000
Message-ID: <553837.patch.13e05d0bc2ac@nixpkgs.nixlore.dev>
In-Reply-To: <553837@nixpkgs.nixlore.dev>
References: <553837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553837/commits/13e05d0bc2ac5f8c464ab2d7a498a38bfbc76945
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml        | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 20325dcdbb60..3286e9bcaee7 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -215,13 +215,10 @@ package-maintainers:
     - elynx-seq
     - elynx-tools
     - elynx-tree
-    - glasso
     - mcmc
     - pava
     - slynx
     - tlynx
-    - xmonad
-    - xmonad-contrib
   erictapen:
     - hakyll
   gridaphobe:
