From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/36] haskellPackages.prolens: disable tests on unsupported platforms
Date: Tue, 03 Nov 2026 23:21:18 +0000
Message-ID: <582880.patch.e2d5f14c3c4b@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/e2d5f14c3c4b2bcc427f7fc279889386f7ba4161
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d7c415409f8e..9f9caf0c03fb 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -822,6 +822,7 @@ with haskellLib;
   polysemy = dontCheckIf self.inspection-testing.meta.broken super.polysemy;
   polysemy-plugin = dontCheckIf self.inspection-testing.meta.broken super.polysemy-plugin;
   postgresql-simple = dontCheckIf self.inspection-testing.meta.broken super.postgresql-simple;
+  prolens = dontCheckIf self.inspection-testing.meta.broken super.prolens;
 
   # Too strict bounds on filepath, hpsec, tasty, tasty-quickcheck, transformers
   # https://github.com/illia-shkroba/pfile/issues/3
