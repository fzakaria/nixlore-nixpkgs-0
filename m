From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wechat: 4.1.4.15-31252 -> 4.1.4.17-31268 for darwin
Date: Mon, 10 Nov 2025 12:51:36 +0000
Message-ID: <460334.patch.aad7c6399cad@nixpkgs.nixlore.dev>
In-Reply-To: <460334@nixpkgs.nixlore.dev>
References: <460334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460334/commits/aad7c6399cadcbdc4d27fed8bd4b1262d7f8840a
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wechat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/wechat/package.nix b/pkgs/by-name/we/wechat/package.nix
index 5b748f1fac79..dc1707c77fa5 100644
--- a/pkgs/by-name/we/wechat/package.nix
+++ b/pkgs/by-name/we/wechat/package.nix
@@ -30,14 +30,14 @@ let
       # https://dldir1.qq.com/weixin/mac/mac-release.xml
       any-darwin =
         let
-          version = "4.1.4.15-31252";
+          version = "4.1.4.17-31268";
           version' = lib.replaceString "-" "_" version;
         in
         {
           inherit version;
           src = fetchurl {
             url = "https://dldir1v6.qq.com/weixin/Universal/Mac/xWeChatMac_universal_${version'}.dmg";
-            hash = "sha256-nG9fYaQjeCwYFV7yKdlUxbXnFALc1VomQ/hnGQtJ17o=";
+            hash = "sha256-kGIkNtHWsJVeWQ1cKKoOQX2wN8iKihoS2bnghHDP73Y=";
           };
         };
     in
