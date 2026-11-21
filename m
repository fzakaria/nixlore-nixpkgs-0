From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] haskellPackages.time-compat: allow QuickCheck >= 2.17
Date: Sat, 21 Nov 2026 12:31:29 +0000
Message-ID: <591265.patch.b8b98d45b028@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/b8b98d45b028e71a25a264d58dba26b43aa65c67
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d5a153a85bbb..c942d97746e0 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -417,6 +417,8 @@ with haskellLib;
         "!/taiClock/"
       ])
     ];
+    # Too strict upper bound on QuickCheck (<2.17)
+    jailbreak = true;
   }) super.time-compat;
 
   # 2023-06-28: Test error: https://hydra.nixos.org/build/225565149
