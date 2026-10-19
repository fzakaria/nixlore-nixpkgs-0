From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] wechat: 4.1.13.8 -> 4.1.13.26
Date: Mon, 19 Oct 2026 08:21:11 +0000
Message-ID: <575877.patch.5959013744d7@nixpkgs.nixlore.dev>
In-Reply-To: <575877@nixpkgs.nixlore.dev>
References: <575877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575877/commits/5959013744d7a79669cba63239646a6a451c0ee0
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b6c6226b61cd0e89b684f832a6336fb7804a93c3)
---
 pkgs/by-name/we/wechat/sources.json | 28 +++++++++++++++++++---------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/we/wechat/sources.json b/pkgs/by-name/we/wechat/sources.json
index 37938d8aa106..58bbb51fdc44 100644
--- a/pkgs/by-name/we/wechat/sources.json
+++ b/pkgs/by-name/we/wechat/sources.json
@@ -1,23 +1,33 @@
 {
   "aarch64-darwin": {
-    "version": "4.1.13.59-269627",
+    "version": "4.1.15.55-270135",
     "src": {
-      "url": "https://dldir1v6.qq.com/weixin/Universal/Mac/xWeChatMac_universal_4.1.13.59_269627.dmg",
-      "hash": "sha256-45zrtADGKikIfN+BQRMR74Pnmr4VHfXShamWEnOTdOk="
+      "url": "https://dldir1v6.qq.com/weixin/Universal/Mac/xWeChatMac_universal_4.1.15.55_270135.dmg",
+      "hash": "sha256-zuo1XVyTQZZY93f90QEPmxnRT6ttxVKvnCCM3a1/JI8="
     }
   },
   "x86_64-linux": {
-    "version": "4.1.13.8",
+    "version": "4.1.13.26",
     "src": {
-      "url": "https://web.archive.org/web/20260818044436if_/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_x86_64.AppImage",
-      "hash": "sha256-RX26ArkbAxzdRBLu4HT7v/udnQax5Q/Bgi00hw4RSZA="
+      "url": "https://web.archive.org/web/20261016045027id_/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_x86_64.AppImage",
+      "hash": "sha256-RSYYC8qYASh5FZmvEi/0eVACpXFaUQ9qZUgOK+aHQkQ="
+    },
+    "upstream": {
+      "url": "https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_x86_64.AppImage",
+      "x-cos-hash-crc64ecma": "8546959459320172836",
+      "x-cos-version-id": "MTg0NDQ5NTIyNzg5OTU1OTExNTE"
     }
   },
   "aarch64-linux": {
-    "version": "4.1.13.8",
+    "version": "4.1.13.26",
     "src": {
-      "url": "https://web.archive.org/web/20260818044444if_/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_arm64.AppImage",
-      "hash": "sha256-RLHhac3wSS1C9rx3GsA07Tp1EzxSf2LLBMyPtrECnUY="
+      "url": "https://web.archive.org/web/20261019063855id_/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_arm64.AppImage",
+      "hash": "sha256-Awe3ndJWX7C6w63S7e4QzrKjwgcSAOZriE4ZxM1I/0g="
+    },
+    "upstream": {
+      "url": "https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_arm64.AppImage",
+      "x-cos-hash-crc64ecma": "2533586403816119198",
+      "x-cos-version-id": "MTg0NDQ5NTIyNzg5NjUzODMzNTc"
     }
   }
 }
