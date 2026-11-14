From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] haskellPackages.cut-the-crap: use `yt-dlp` instead of `youtube-dl`
Date: Sat, 14 Nov 2026 08:30:29 +0000
Message-ID: <588018.patch.79036fd49b82@nixpkgs.nixlore.dev>
In-Reply-To: <588018@nixpkgs.nixlore.dev>
References: <588018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588018/commits/79036fd49b82939cb2f854d246abd58ec6349276
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index af16d9d41373..f8c29a9acb8b 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1458,7 +1458,7 @@ builtins.intersectAttrs super {
     let
       path = pkgs.lib.makeBinPath [
         pkgs.ffmpeg
-        pkgs.youtube-dl
+        pkgs.yt-dlp
       ];
     in
     overrideCabal (_drv: {
