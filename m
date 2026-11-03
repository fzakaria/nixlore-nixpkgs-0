From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/36] haskellPackages.linear-base_0_7_0: disable tests on unsupported platforms
Date: Tue, 03 Nov 2026 23:21:10 +0000
Message-ID: <582880.patch.38cd010a8df6@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/38cd010a8df6f9a0287de7409d0b2044f7cb2722
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 90d86d3aeb06..c27ce3eff891 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -815,6 +815,7 @@ with haskellLib;
   hkt = dontCheckIf self.inspection-testing.meta.broken super.hkt;
   large-hashable = dontCheckIf self.inspection-testing.meta.broken super.large-hashable;
   linear-base = dontCheckIf self.inspection-testing.meta.broken super.linear-base;
+  linear-base_0_7_0 = dontCheckIf self.inspection-testing.meta.broken super.linear-base_0_7_0;
 
   # Too strict bounds on filepath, hpsec, tasty, tasty-quickcheck, transformers
   # https://github.com/illia-shkroba/pfile/issues/3
