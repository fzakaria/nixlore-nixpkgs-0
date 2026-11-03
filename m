From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/36] haskellPackages.ghc-justdoit: disable tests on unsupported platforms
Date: Tue, 03 Nov 2026 23:21:06 +0000
Message-ID: <582880.patch.1ffc936a63b5@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/1ffc936a63b552c655dfda19c0aa3ef09fe8e3f9
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 878276f2abf4..04c161c536a7 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -811,6 +811,7 @@ with haskellLib;
   generic-lens_2_3_0_0 = dontCheckIf self.inspection-testing.meta.broken super.generic-lens_2_3_0_0;
   generic-optics = dontCheckIf self.inspection-testing.meta.broken super.generic-optics;
   generic-optics_2_3_0_0 = dontCheckIf self.inspection-testing.meta.broken super.generic-optics_2_3_0_0;
+  ghc-justdoit = dontCheckIf self.inspection-testing.meta.broken super.ghc-justdoit;
 
   # Too strict bounds on filepath, hpsec, tasty, tasty-quickcheck, transformers
   # https://github.com/illia-shkroba/pfile/issues/3
