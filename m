From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/36] haskellPackages.polysemy: disable tests on unsupported platforms
Date: Tue, 03 Nov 2026 23:21:15 +0000
Message-ID: <582880.patch.4aa2cd58be1a@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/4aa2cd58be1a67f0126b2c1f34bbcad51062a4b2
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e45e8721f900..27111a5dfaf3 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -819,6 +819,7 @@ with haskellLib;
   loopbreaker = dontCheckIf self.inspection-testing.meta.broken super.loopbreaker;
   mockcat_1_4_1_1 = dontCheckIf self.inspection-testing.meta.broken super.mockcat_1_4_1_1;
   named_0_4_0_0 = dontCheckIf self.inspection-testing.meta.broken super.named_0_4_0_0;
+  polysemy = dontCheckIf self.inspection-testing.meta.broken super.polysemy;
 
   # Too strict bounds on filepath, hpsec, tasty, tasty-quickcheck, transformers
   # https://github.com/illia-shkroba/pfile/issues/3
