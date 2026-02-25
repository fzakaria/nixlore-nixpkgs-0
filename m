From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] haskell.packages.ghc914.tagged: 0.8.9 -> 0.8.10
Date: Wed, 25 Feb 2026 11:48:04 +0000
Message-ID: <493994.patch.aa3baf2a951b@nixpkgs.nixlore.dev>
In-Reply-To: <493994@nixpkgs.nixlore.dev>
References: <493994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493994/commits/aa3baf2a951b45fa0fd8bbe83a44f61998f40f56
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index ddf329b1eb7e..3d17d5691c56 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -75,6 +75,7 @@ with haskellLib;
   #
 
   parallel = doDistribute self.parallel_3_3_0_0;
+  tagged = doDistribute self.tagged_0_8_10;
 
   #
   # Jailbreaks
