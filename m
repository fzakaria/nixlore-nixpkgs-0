From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/36] haskellPackages.fin: disable tests on unsupported platforms
Date: Tue, 03 Nov 2026 23:21:00 +0000
Message-ID: <582880.patch.f1a21d7835a5@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/f1a21d7835a5fa0c94ebb80d9625416292289a80
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c777f9abd30c..d1dfe855a2d9 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -804,6 +804,7 @@ with haskellLib;
   aeson-modern-tojson = dontCheckIf self.inspection-testing.meta.broken super.aeson-modern-tojson;
   algebraic-graphs_0_8 = dontCheckIf self.inspection-testing.meta.broken super.algebraic-graphs_0_8;
   data-elevator = dontCheckIf self.inspection-testing.meta.broken super.data-elevator;
+  fin = dontCheckIf self.inspection-testing.meta.broken super.fin;
   generic-lens = dontCheckIf self.inspection-testing.meta.broken super.generic-lens;
 
   # Too strict bounds on filepath, hpsec, tasty, tasty-quickcheck, transformers
