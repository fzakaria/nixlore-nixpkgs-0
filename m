From: "larry" <26318510+larry0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] wechat: add larry0x as maintainer
Date: Fri, 04 Sep 2026 03:32:56 +0000
Message-ID: <559740.patch.303dfa3904bf@nixpkgs.nixlore.dev>
In-Reply-To: <559740@nixpkgs.nixlore.dev>
References: <559740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559740/commits/303dfa3904bf70f1398e85305613a62356505401
X-GitHub-Login: larry0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/we/wechat/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/wechat/package.nix b/pkgs/by-name/we/wechat/package.nix
index 9e15b88bacbd..1251c2597f43 100644
--- a/pkgs/by-name/we/wechat/package.nix
+++ b/pkgs/by-name/we/wechat/package.nix
@@ -15,7 +15,10 @@ let
     downloadPage = "https://linux.weixin.qq.com/en";
     license = lib.licenses.unfree;
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    maintainers = with lib.maintainers; [ prince213 ];
+    maintainers = with lib.maintainers; [
+      larry0x
+      prince213
+    ];
     mainProgram = "wechat";
     platforms = [
       "aarch64-darwin"
