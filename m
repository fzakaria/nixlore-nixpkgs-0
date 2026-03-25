From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] triforce-lv: build on x86_64-linux
Date: Wed, 25 Mar 2026 21:06:44 +0000
Message-ID: <503503.patch.5efe28a4d081@nixpkgs.nixlore.dev>
In-Reply-To: <503503@nixpkgs.nixlore.dev>
References: <503503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503503/commits/5efe28a4d081cc2d5d09d429702cdcd9f97d16af
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As requested in #503323
---
 pkgs/by-name/tr/triforce-lv2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/triforce-lv2/package.nix b/pkgs/by-name/tr/triforce-lv2/package.nix
index c3c8f3da2bc6..9a6de99c530d 100644
--- a/pkgs/by-name/tr/triforce-lv2/package.nix
+++ b/pkgs/by-name/tr/triforce-lv2/package.nix
@@ -54,6 +54,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       yuka
     ];
-    platforms = [ "aarch64-linux" ];
+    platforms = lib.platforms.linux;
   };
 })
