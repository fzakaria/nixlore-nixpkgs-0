From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] wechat: add moraxyc as maintainer
Date: Fri, 16 Oct 2026 06:19:15 +0000
Message-ID: <574719.patch.a1b2eaf6387f@nixpkgs.nixlore.dev>
In-Reply-To: <574719@nixpkgs.nixlore.dev>
References: <574719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574719/commits/a1b2eaf6387faf227d1d94f061dd60ff95d40b8d
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wechat/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/we/wechat/package.nix b/pkgs/by-name/we/wechat/package.nix
index c7c76eef6436..9917455f4f4a 100644
--- a/pkgs/by-name/we/wechat/package.nix
+++ b/pkgs/by-name/we/wechat/package.nix
@@ -20,6 +20,7 @@ let
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     maintainers = with lib.maintainers; [
       larry0x
+      moraxyc
       prince213
     ];
     mainProgram = "wechat";
