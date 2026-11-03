From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/36] haskellPackages.generic-lens_2_3_0_0: disable tests on unsupported platforms
Date: Tue, 03 Nov 2026 23:21:03 +0000
Message-ID: <582880.patch.4da84828704d@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/4da84828704d4cc857fa369d288cb867277b83ea
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 063a43717748..2f382cfa6a37 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -808,6 +808,7 @@ with haskellLib;
   fused-effects = dontCheckIf self.inspection-testing.meta.broken super.fused-effects;
   generic-labels = dontCheckIf self.inspection-testing.meta.broken super.generic-labels;
   generic-lens = dontCheckIf self.inspection-testing.meta.broken super.generic-lens;
+  generic-lens_2_3_0_0 = dontCheckIf self.inspection-testing.meta.broken super.generic-lens_2_3_0_0;
 
   # Too strict bounds on filepath, hpsec, tasty, tasty-quickcheck, transformers
   # https://github.com/illia-shkroba/pfile/issues/3
