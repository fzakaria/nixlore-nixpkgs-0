From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yubiswitch: edit description
Date: Fri, 29 May 2026 12:45:22 +0000
Message-ID: <525558.patch.b24aa576f9a9@nixpkgs.nixlore.dev>
In-Reply-To: <525558@nixpkgs.nixlore.dev>
References: <525558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525558/commits/b24aa576f9a96d1552aceef047a7228a1de6382c
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
---
 pkgs/by-name/yu/yubiswitch/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/yu/yubiswitch/package.nix b/pkgs/by-name/yu/yubiswitch/package.nix
index 2132f42e99d2..353ae10d06d0 100644
--- a/pkgs/by-name/yu/yubiswitch/package.nix
+++ b/pkgs/by-name/yu/yubiswitch/package.nix
@@ -28,7 +28,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "macOS status bar application to enable/disable a Yubikey Nano";
+    description = "The macOS status bar application to enable/disable Yubikeys.";
     homepage = "https://github.com/pallotron/yubiswitch";
     changelog = "https://github.com/pallotron/yubiswitch/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
