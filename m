From: "YoshiRulz" <OSSYoshiRulz+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yarg: set `meta.mainProgram`
Date: Fri, 26 Jun 2026 06:41:07 +0000
Message-ID: <535505.patch.57f0453bce52@nixpkgs.nixlore.dev>
In-Reply-To: <535505@nixpkgs.nixlore.dev>
References: <535505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535505/commits/57f0453bce527625da9716794e7351901b04e112
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarg/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ya/yarg/package.nix b/pkgs/by-name/ya/yarg/package.nix
index 8c9d02f77393..5ed47557f887 100644
--- a/pkgs/by-name/ya/yarg/package.nix
+++ b/pkgs/by-name/ya/yarg/package.nix
@@ -122,6 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/YARC-Official/YARG/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [ kira-bruneau ];
+    mainProgram = "yarg";
     platforms = [ "x86_64-linux" ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
