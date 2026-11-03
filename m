From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/36] haskellPackages.generic-labels: disable tests on unsupported platforms
Date: Tue, 03 Nov 2026 23:21:02 +0000
Message-ID: <582880.patch.0537a781b73e@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/0537a781b73e6c346755b32f7df87a7e6e736368
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b96cae89f9df..063a43717748 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -806,6 +806,7 @@ with haskellLib;
   data-elevator = dontCheckIf self.inspection-testing.meta.broken super.data-elevator;
   fin = dontCheckIf self.inspection-testing.meta.broken super.fin;
   fused-effects = dontCheckIf self.inspection-testing.meta.broken super.fused-effects;
+  generic-labels = dontCheckIf self.inspection-testing.meta.broken super.generic-labels;
   generic-lens = dontCheckIf self.inspection-testing.meta.broken super.generic-lens;
 
   # Too strict bounds on filepath, hpsec, tasty, tasty-quickcheck, transformers
