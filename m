From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/36] haskellPackages.polysemy-plugin: disable tests on unsupported platforms
Date: Tue, 03 Nov 2026 23:21:16 +0000
Message-ID: <582880.patch.c0d966c4543b@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/c0d966c4543b98bb82650bd1ba6e78428f5859f5
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 27111a5dfaf3..56bb7e62bb46 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -820,6 +820,7 @@ with haskellLib;
   mockcat_1_4_1_1 = dontCheckIf self.inspection-testing.meta.broken super.mockcat_1_4_1_1;
   named_0_4_0_0 = dontCheckIf self.inspection-testing.meta.broken super.named_0_4_0_0;
   polysemy = dontCheckIf self.inspection-testing.meta.broken super.polysemy;
+  polysemy-plugin = dontCheckIf self.inspection-testing.meta.broken super.polysemy-plugin;
 
   # Too strict bounds on filepath, hpsec, tasty, tasty-quickcheck, transformers
   # https://github.com/illia-shkroba/pfile/issues/3
