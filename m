From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nbench: mark unfree due to no license
Date: Fri, 11 Sep 2026 05:35:23 +0000
Message-ID: <562150.patch.6daed82f57d5@nixpkgs.nixlore.dev>
In-Reply-To: <562150@nixpkgs.nixlore.dev>
References: <562150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562150/commits/6daed82f57d5709f92490939cf67e380acd2d7e7
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbench/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nb/nbench/package.nix b/pkgs/by-name/nb/nbench/package.nix
index 6327471caabb..024783a920a3 100644
--- a/pkgs/by-name/nb/nbench/package.nix
+++ b/pkgs/by-name/nb/nbench/package.nix
@@ -40,5 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ bennofs ];
     mainProgram = "nbench";
+    license = lib.licenses.unfree;
   };
 })
