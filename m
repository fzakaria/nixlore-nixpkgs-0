From: "e1618033" <dev@ronapa.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] internxt-drive: add mainProgram
Date: Sat, 18 Apr 2026 22:17:09 +0000
Message-ID: <511247.patch.07ded9acddff@nixpkgs.nixlore.dev>
In-Reply-To: <511247@nixpkgs.nixlore.dev>
References: <511247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511247/commits/07ded9acddff035030054e8587c934b0f3ccb9da
X-GitHub-Login: e1618033
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/internxt-drive/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/in/internxt-drive/package.nix b/pkgs/by-name/in/internxt-drive/package.nix
index 157b58c691db..e3ced770924e 100644
--- a/pkgs/by-name/in/internxt-drive/package.nix
+++ b/pkgs/by-name/in/internxt-drive/package.nix
@@ -22,6 +22,7 @@
     platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ e1618033 ];
     sourceProvenance = [ sourceTypes.binaryNativeCode ];
+    mainProgram = "internxt-drive";
   };
 }).overrideAttrs
   (_: {
