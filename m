From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libmpc: Update license to LGPLv3+
Date: Mon, 27 Jul 2026 19:14:17 +0000
Message-ID: <546394.patch.5862773b8feb@nixpkgs.nixlore.dev>
In-Reply-To: <546394@nixpkgs.nixlore.dev>
References: <546394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546394/commits/5862773b8febd0541da90ffb876a41163f314da9
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relicensed since 1.0.0:
https://gitlab.inria.fr/mpc/mpc/-/commit/7a974f8bcd776292f32e9a40c13af210c81c0b4f
---
 pkgs/by-name/li/libmpc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libmpc/package.nix b/pkgs/by-name/li/libmpc/package.nix
index 908ff90ff44a..4bfea7b7bd24 100644
--- a/pkgs/by-name/li/libmpc/package.nix
+++ b/pkgs/by-name/li/libmpc/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
     homepage = "https://www.multiprecision.org/mpc/";
-    license = lib.licenses.lgpl2Plus;
+    license = lib.licenses.lgpl3Plus;
 
     platforms = lib.platforms.all;
     maintainers = [ ];
