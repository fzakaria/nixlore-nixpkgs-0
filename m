From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/36] haskellPackages.generic-optics_2_3_0_0: disable tests on unsupported platforms
Date: Tue, 03 Nov 2026 23:21:05 +0000
Message-ID: <582880.patch.55d1907e5271@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/55d1907e5271306cc428a292c17a2eba2eec0955
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 25523701c98e..878276f2abf4 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -810,6 +810,7 @@ with haskellLib;
   generic-lens = dontCheckIf self.inspection-testing.meta.broken super.generic-lens;
   generic-lens_2_3_0_0 = dontCheckIf self.inspection-testing.meta.broken super.generic-lens_2_3_0_0;
   generic-optics = dontCheckIf self.inspection-testing.meta.broken super.generic-optics;
+  generic-optics_2_3_0_0 = dontCheckIf self.inspection-testing.meta.broken super.generic-optics_2_3_0_0;
 
   # Too strict bounds on filepath, hpsec, tasty, tasty-quickcheck, transformers
   # https://github.com/illia-shkroba/pfile/issues/3
