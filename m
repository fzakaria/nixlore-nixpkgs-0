From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wechat: 4.1.8.106-37335 -> 4.1.9.51-38789 for darwin
Date: Tue, 12 May 2026 03:28:37 +0000
Message-ID: <519235.patch.339074b7b437@nixpkgs.nixlore.dev>
In-Reply-To: <519235@nixpkgs.nixlore.dev>
References: <519235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519235/commits/339074b7b437c241b94daed1b80f7ae5505f69c6
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wechat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/wechat/package.nix b/pkgs/by-name/we/wechat/package.nix
index 2e57b779d37b..b795f014c5b3 100644
--- a/pkgs/by-name/we/wechat/package.nix
+++ b/pkgs/by-name/we/wechat/package.nix
@@ -30,14 +30,14 @@ let
       # https://dldir1.qq.com/weixin/mac/mac-release.xml
       any-darwin =
         let
-          version = "4.1.8.106-37335";
+          version = "4.1.9.51-38789";
           version' = lib.replaceString "-" "_" version;
         in
         {
           inherit version;
           src = fetchurl {
             url = "https://dldir1v6.qq.com/weixin/Universal/Mac/xWeChatMac_universal_${version'}.dmg";
-            hash = "sha256-lygjqWbNqh9fCnhbyfEhnRdKdfQ9MOwPv5unqwJJsvE=";
+            hash = "sha256-w3JEATYQRKmErOjJ+My//S0E6bp1xM+HLh+RQ5c5RiE=";
           };
         };
     in
