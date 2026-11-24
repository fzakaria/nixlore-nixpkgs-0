From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iptstate: add kamadorueda to maintainers
Date: Tue, 24 Nov 2026 08:16:02 +0000
Message-ID: <592476.patch.6244c417e76e@nixpkgs.nixlore.dev>
In-Reply-To: <592476@nixpkgs.nixlore.dev>
References: <592476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592476/commits/6244c417e76e5b73debfb4e01c39cb8094cd4afa
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/ip/iptstate/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ip/iptstate/package.nix b/pkgs/by-name/ip/iptstate/package.nix
index 8ee1a5b39a4d..b8726135c9b8 100644
--- a/pkgs/by-name/ip/iptstate/package.nix
+++ b/pkgs/by-name/ip/iptstate/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "iptstate";
     homepage = "https://github.com/jaymzh/iptstate";
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
     downloadPage = "https://github.com/jaymzh/iptstate/releases";
     license = lib.licenses.zlib;
   };
