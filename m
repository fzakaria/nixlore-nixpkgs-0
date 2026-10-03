From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] kitty-bin: add meta.mainDarwinApp
Date: Sat, 03 Oct 2026 14:21:25 +0000
Message-ID: <569850.patch.901ddf184efd@nixpkgs.nixlore.dev>
In-Reply-To: <569850@nixpkgs.nixlore.dev>
References: <569850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569850/commits/901ddf184efd2b3d57b165be664e87dd904be05b
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitty-bin/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ki/kitty-bin/package.nix b/pkgs/by-name/ki/kitty-bin/package.nix
index 4613e18acd8a..d9fff66f8e59 100644
--- a/pkgs/by-name/ki/kitty-bin/package.nix
+++ b/pkgs/by-name/ki/kitty-bin/package.nix
@@ -45,6 +45,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = lib.platforms.darwin;
     mainProgram = "kitty";
+    mainDarwinApp = "kitty.app";
     maintainers = with lib.maintainers; [ carlossless ];
   };
 })
