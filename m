From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipbus-uhal: add license
Date: Tue, 08 Sep 2026 18:54:34 +0000
Message-ID: <561377.patch.a081310db218@nixpkgs.nixlore.dev>
In-Reply-To: <561377@nixpkgs.nixlore.dev>
References: <561377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561377/commits/a081310db218e5eadfa17b257e9b2696c35bfbc8
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipbus-uhal/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ip/ipbus-uhal/package.nix b/pkgs/by-name/ip/ipbus-uhal/package.nix
index 52292115695d..2d0038751ddd 100644
--- a/pkgs/by-name/ip/ipbus-uhal/package.nix
+++ b/pkgs/by-name/ip/ipbus-uhal/package.nix
@@ -70,5 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://ipbus.web.cern.ch/";
     maintainers = [ lib.maintainers.bashsu ];
     mainProgram = "ipbus-uhal";
+    license = lib.licenses.gpl3Plus;
   };
 })
