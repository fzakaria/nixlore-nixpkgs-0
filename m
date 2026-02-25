From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] haskell.packages.ghc914.parallel: 3.2.2.0 -> 3.3.0.0
Date: Wed, 25 Feb 2026 11:48:03 +0000
Message-ID: <493994.patch.e8ac1faff9e0@nixpkgs.nixlore.dev>
In-Reply-To: <493994@nixpkgs.nixlore.dev>
References: <493994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493994/commits/e8ac1faff9e0b0ef66c8b7a29c72b8c029dbe3b1
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index 922a1bb72554..ddf329b1eb7e 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -74,6 +74,8 @@ with haskellLib;
   # Version upgrades
   #
 
+  parallel = doDistribute self.parallel_3_3_0_0;
+
   #
   # Jailbreaks
   #
