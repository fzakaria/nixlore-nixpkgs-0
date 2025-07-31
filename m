From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] haskell.packages.ghc8107.ghc-bignum: reenable testing on Hydra
Date: Thu, 31 Jul 2025 10:48:32 +0000
Message-ID: <429810.patch.14e0b023ab12@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/14e0b023ab128bf9c8bb52933f9a0d50379586e6
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
index 0533fc57200d..dd77b35f4762 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
@@ -85,6 +85,7 @@ self: super: {
         relative = "libraries/ghc-bignum";
       })
     ])
+    doDistribute
   ];
 
   # only broken for >= 9.6
