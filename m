From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.hoogle: fix version
Date: Mon, 31 Aug 2026 21:13:02 +0000
Message-ID: <558552.patch.cd641314f125@nixpkgs.nixlore.dev>
In-Reply-To: <558552@nixpkgs.nixlore.dev>
References: <558552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558552/commits/cd641314f125a15165bd3c1cba2c49d991ade4de
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d9615fe10f1c..f510e9b0b664 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2341,7 +2341,7 @@ with haskellLib;
 
   # Latest release depends on crypton-connection ==0.3.2 https://github.com/ndmitchell/hoogle/issues/435
   hoogle = overrideSrc {
-    version = "unstable-2024-07-29";
+    version = "5.0.18.4-unstable-2024-07-28";
     src = pkgs.fetchFromGitHub {
       owner = "ndmitchell";
       repo = "hoogle";
