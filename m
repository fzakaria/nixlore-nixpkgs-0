From: "DarkGuibrine" <darkgui@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keyguard: add darkguibrine as maintainer
Date: Thu, 26 Nov 2026 23:10:14 +0000
Message-ID: <593898.patch.f56bc22e6d40@nixpkgs.nixlore.dev>
In-Reply-To: <593898@nixpkgs.nixlore.dev>
References: <593898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593898/commits/f56bc22e6d4000a533252ca4590fcd3f61ff9c1d
X-GitHub-Login: DarkGuibrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 pkgs/by-name/ke/keyguard/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index 2699d3965ea8..109b0b1194ad 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/AChep/keyguard-app";
     mainProgram = "Keyguard";
     license = lib.licenses.unfree;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ darkguibrine ];
     sourceProvenance = with lib.sourceTypes; [
       fromSource
       binaryBytecode
