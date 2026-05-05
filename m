From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-power-menu: set license
Date: Tue, 05 May 2026 19:13:04 +0000
Message-ID: <516985.patch.629ef0430dad@nixpkgs.nixlore.dev>
In-Reply-To: <516985@nixpkgs.nixlore.dev>
References: <516985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516985/commits/629ef0430dada7da0e16f7223aed3b2f5fc70c38
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/jluttine/rofi-power-menu/blob/master/COPYING
---
 pkgs/by-name/ro/rofi-power-menu/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ro/rofi-power-menu/package.nix b/pkgs/by-name/ro/rofi-power-menu/package.nix
index 1d1219cc31f7..1b149a5b785c 100644
--- a/pkgs/by-name/ro/rofi-power-menu/package.nix
+++ b/pkgs/by-name/ro/rofi-power-menu/package.nix
@@ -27,5 +27,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ ikervagyok ];
     platforms = lib.platforms.linux;
     mainProgram = "rofi-power-menu";
+    license = lib.licenses.mit;
   };
 })
