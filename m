From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] haskell.packages.ghc914.unordered-containers: 0.2.20.1 -> 0.2.21
Date: Wed, 25 Feb 2026 11:48:05 +0000
Message-ID: <493994.patch.8324100924aa@nixpkgs.nixlore.dev>
In-Reply-To: <493994@nixpkgs.nixlore.dev>
References: <493994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493994/commits/8324100924aa7b25e1bed75dd6bd0f1f51678895
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index 3d17d5691c56..30e0bc55e2ba 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -76,6 +76,7 @@ with haskellLib;
 
   parallel = doDistribute self.parallel_3_3_0_0;
   tagged = doDistribute self.tagged_0_8_10;
+  unordered-containers = doDistribute self.unordered-containers_0_2_21;
 
   #
   # Jailbreaks
