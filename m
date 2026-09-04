From: "larry" <26318510+larry0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] wechat: 4.1.8.106-37335 -> 4.1.13.59-269627 for darwin
Date: Fri, 04 Sep 2026 03:32:54 +0000
Message-ID: <559740.patch.cc68f9b615fb@nixpkgs.nixlore.dev>
In-Reply-To: <559740@nixpkgs.nixlore.dev>
References: <559740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559740/commits/cc68f9b615fbda3ce5010ecb0caca50024ebb072
X-GitHub-Login: larry0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/we/wechat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/wechat/package.nix b/pkgs/by-name/we/wechat/package.nix
index a09398e05dd0..f1ff71f00071 100644
--- a/pkgs/by-name/we/wechat/package.nix
+++ b/pkgs/by-name/we/wechat/package.nix
@@ -28,14 +28,14 @@ let
     # https://dldir1.qq.com/weixin/mac/mac-release.xml
     aarch64-darwin =
       let
-        version = "4.1.8.106-37335";
+        version = "4.1.13.59-269627";
         version' = lib.replaceString "-" "_" version;
       in
       {
         inherit version;
         src = fetchurl {
           url = "https://dldir1v6.qq.com/weixin/Universal/Mac/xWeChatMac_universal_${version'}.dmg";
-          hash = "sha256-lygjqWbNqh9fCnhbyfEhnRdKdfQ9MOwPv5unqwJJsvE=";
+          hash = "sha256-45zrtADGKikIfN+BQRMR74Pnmr4VHfXShamWEnOTdOk=";
         };
       };
     # use https://web.archive.org/save to archive the Linux versions
