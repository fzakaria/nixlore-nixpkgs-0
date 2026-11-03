From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/36] haskellPackages.named_0_4_0_0: disable tests on unsupported platforms
Date: Tue, 03 Nov 2026 23:21:13 +0000
Message-ID: <582880.patch.868099f3b812@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/868099f3b812ea441ec3db7d33e09bd91507d87e
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7ce3b2b803f3..1f4eeb0f3844 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -818,6 +818,7 @@ with haskellLib;
   linear-base_0_7_0 = dontCheckIf self.inspection-testing.meta.broken super.linear-base_0_7_0;
   loopbreaker = dontCheckIf self.inspection-testing.meta.broken super.loopbreaker;
   mockcat_1_4_1_1 = dontCheckIf self.inspection-testing.meta.broken super.mockcat_1_4_1_1;
+  named_0_4_0_0 = dontCheckIf self.inspection-testing.meta.broken super.named_0_4_0_0;
 
   # Too strict bounds on filepath, hpsec, tasty, tasty-quickcheck, transformers
   # https://github.com/illia-shkroba/pfile/issues/3
