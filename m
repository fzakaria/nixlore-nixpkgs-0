From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/36] haskellPackages.generic-optics: disable tests on unsupported platforms
Date: Tue, 03 Nov 2026 23:21:04 +0000
Message-ID: <582880.patch.2a96fb97d6bf@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/2a96fb97d6bf273c2310b2c9c8fb66fe172d1a11
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 2f382cfa6a37..25523701c98e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -809,6 +809,7 @@ with haskellLib;
   generic-labels = dontCheckIf self.inspection-testing.meta.broken super.generic-labels;
   generic-lens = dontCheckIf self.inspection-testing.meta.broken super.generic-lens;
   generic-lens_2_3_0_0 = dontCheckIf self.inspection-testing.meta.broken super.generic-lens_2_3_0_0;
+  generic-optics = dontCheckIf self.inspection-testing.meta.broken super.generic-optics;
 
   # Too strict bounds on filepath, hpsec, tasty, tasty-quickcheck, transformers
   # https://github.com/illia-shkroba/pfile/issues/3
