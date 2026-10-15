From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xcodes: add matteopacini as maintainer
Date: Thu, 15 Oct 2026 21:02:21 +0000
Message-ID: <574604.patch.d4f7f9bebf01@nixpkgs.nixlore.dev>
In-Reply-To: <574604@nixpkgs.nixlore.dev>
References: <574604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574604/commits/d4f7f9bebf01fc90881895c08c67f47afb1ed7e1
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/xc/xcodes/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xc/xcodes/package.nix b/pkgs/by-name/xc/xcodes/package.nix
index 782227cccc92..2346faaddbc1 100644
--- a/pkgs/by-name/xc/xcodes/package.nix
+++ b/pkgs/by-name/xc/xcodes/package.nix
@@ -53,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       _0x120581f
       emilytrau
+      matteopacini
     ];
     platforms = lib.platforms.darwin;
   };
