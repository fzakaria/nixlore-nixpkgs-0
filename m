From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] wechat: add moraxyc as maintainer
Date: Mon, 19 Oct 2026 08:21:12 +0000
Message-ID: <575877.patch.f0fe1fe41c1a@nixpkgs.nixlore.dev>
In-Reply-To: <575877@nixpkgs.nixlore.dev>
References: <575877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575877/commits/f0fe1fe41c1aa44e8c4f1986bcc210e7ba7271bc
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a1b2eaf6387faf227d1d94f061dd60ff95d40b8d)
---
 pkgs/by-name/we/wechat/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/wechat/package.nix b/pkgs/by-name/we/wechat/package.nix
index e3e6178f2f0a..0eac8194cd39 100644
--- a/pkgs/by-name/we/wechat/package.nix
+++ b/pkgs/by-name/we/wechat/package.nix
@@ -18,7 +18,10 @@ let
     downloadPage = "https://linux.weixin.qq.com/en";
     license = lib.licenses.unfree;
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    maintainers = with lib.maintainers; [ prince213 ];
+    maintainers = with lib.maintainers; [
+      moraxyc
+      prince213
+    ];
     mainProgram = "wechat";
     platforms = lib.attrNames sources;
   };
