From: "Stefan Weigl-Bosker" <stefan@s00.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.liquid-fixpoint_0_9_6_3_5: unbreak
Date: Tue, 31 Mar 2026 21:12:07 +0000
Message-ID: <505465.patch.31da22b954b1@nixpkgs.nixlore.dev>
In-Reply-To: <505465@nixpkgs.nixlore.dev>
References: <505465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505465/commits/31da22b954b1db4626fc64bd452b4c16ecb95c52
X-GitHub-Login: sweiglbosker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e8afdefc3ea2..d2d68cdd52a7 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3244,6 +3244,7 @@ with haskellLib;
   # i.e. tests assume existence of .git and also fail for some versions of CVC5,
   # including the current one in nixpkgs.
   liquid-fixpoint = dontCheck super.liquid-fixpoint;
+  liquid-fixpoint_0_9_6_3_5 = dontCheck super.liquid-fixpoint_0_9_6_3_5;
 
   # 2025-8-26: Too strict bounds on containers and text, see: https://github.com/stackbuilders/inflections-hs/pull/83
   inflections = doJailbreak super.inflections;
