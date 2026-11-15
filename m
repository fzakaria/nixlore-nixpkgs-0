From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] configuration-ghc-9.14.x.nix: minor cosmetic fix
Date: Sun, 15 Nov 2026 12:06:20 +0000
Message-ID: <588569.patch.809a2c03bf17@nixpkgs.nixlore.dev>
In-Reply-To: <588569@nixpkgs.nixlore.dev>
References: <588569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588569/commits/809a2c03bf1715b475e1cb6b6448c5392e15e76d
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index e7ae06646cd5..658a6f0e2276 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -9,7 +9,7 @@ let
     ver: pkg:
     lib.warnIf (lib.versionOlder ver
       super.${pkg.pname}.version
-    ) "override for haskell.packages.ghc912.${pkg.pname} may no longer be needed" pkg;
+    ) "override for haskell.packages.ghc914.${pkg.pname} may no longer be needed" pkg;
 
 in
 
