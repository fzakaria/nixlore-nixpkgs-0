From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/36] haskellPackages.text_2_1_4: disable tests on unsupported platforms
Date: Tue, 03 Nov 2026 23:21:29 +0000
Message-ID: <582880.patch.66f04642e881@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/66f04642e881df7b8b3f547bc9a9c06fb85dd26f
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 6e4ecce9ba8b..9913a07dc77a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -839,6 +839,7 @@ with haskellLib;
   heph-aligned-storable = dontCheckIf self.tasty-inspection-testing.meta.broken super.heph-aligned-storable;
   infinite-list = dontCheckIf self.tasty-inspection-testing.meta.broken super.infinite-list;
   random = dontCheckIf self.tasty-inspection-testing.meta.broken super.random;
+  text_2_1_4 = dontCheckIf self.tasty-inspection-testing.meta.broken super.text_2_1_4;
 
   # Too strict bounds on filepath, hpsec, tasty, tasty-quickcheck, transformers
   # https://github.com/illia-shkroba/pfile/issues/3
