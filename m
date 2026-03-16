From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wechat: 4.1.0.13 -> 4.1.1.4 on linux
Date: Mon, 16 Mar 2026 04:05:25 +0000
Message-ID: <500290.patch.bc1726a66e9a@nixpkgs.nixlore.dev>
In-Reply-To: <500290@nixpkgs.nixlore.dev>
References: <500290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500290/commits/bc1726a66e9acff8b7111ab0cfd1fffd950b4f65
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ebbfb683632eb0f965523520a621cf5f737d40c6)
---
 pkgs/by-name/we/wechat/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/we/wechat/package.nix b/pkgs/by-name/we/wechat/package.nix
index 4fe5afe4f9d3..a265c5ae7384 100644
--- a/pkgs/by-name/we/wechat/package.nix
+++ b/pkgs/by-name/we/wechat/package.nix
@@ -44,18 +44,21 @@ let
     {
       aarch64-darwin = any-darwin;
       x86_64-darwin = any-darwin;
+      # use https://web.archive.org/save to archive the Linux versions
+      # add `if_` at the end of timestamps to avoid toolbar insertion
+      # for a more complicated guide, see https://en.wikipedia.org/wiki/Help:Using_the_Wayback_Machine
       aarch64-linux = {
-        version = "4.1.0.13";
+        version = "4.1.1.4";
         src = fetchurl {
-          url = "https://web.archive.org/web/20251209092116if_/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_arm64.AppImage";
-          hash = "sha256-/d5crM6IGd0k0fSlBSQx4TpIVX/8iib+an0VMkWMNdw=";
+          url = "https://web.archive.org/web/20260311102559if_/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_arm64.AppImage";
+          hash = "sha256-YlWJxT62tXDaNwYVpsPMC5elFH8fsbI1HjTQn6ePiPo=";
         };
       };
       x86_64-linux = {
-        version = "4.1.0.13";
+        version = "4.1.1.4";
         src = fetchurl {
-          url = "https://web.archive.org/web/20251219062558if_/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_x86_64.AppImage";
-          hash = "sha256-+r5Ebu40GVGG2m2lmCFQ/JkiDsN/u7XEtnLrB98602w=";
+          url = "https://web.archive.org/web/20260311102439if_/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_x86_64.AppImage";
+          hash = "sha256-XxAvFnlljqurGPDgRr+DnuCKbdVvgXBPh02DLHY3Oz8=";
         };
       };
     };
