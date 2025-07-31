From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] top-level/release-haskell.nix: drop redundant jobs
Date: Thu, 31 Jul 2025 10:48:51 +0000
Message-ID: <429810.patch.3ef358192763@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/3ef35819276367f54bd214ed498e5de68d0dbf83
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index e78ee4119991..f5c348c841b5 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -514,14 +514,6 @@ let
                   ;
               };
 
-              haskell.packages.gh910 = {
-                inherit (packagePlatforms pkgs.pkgsCross.ghcjs.haskell.packages.ghc910)
-                  ghc
-                  hello
-                  microlens
-                  ;
-              };
-
               haskell.packages.ghc912 = {
                 inherit (packagePlatforms pkgs.pkgsCross.ghcjs.haskell.packages.ghc912)
                   ghc
