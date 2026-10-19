From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postman: 12.20.1 -> 11.119.1
Date: Mon, 19 Oct 2026 20:57:49 +0000
Message-ID: <576119.patch.1227f812b2e1@nixpkgs.nixlore.dev>
In-Reply-To: <576119@nixpkgs.nixlore.dev>
References: <576119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576119/commits/1227f812b2e10241ab6e51ae254d1ec14bf7c51f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postman/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/postman/package.nix b/pkgs/by-name/po/postman/package.nix
index 11bb67760bec..f60a162f5b3f 100644
--- a/pkgs/by-name/po/postman/package.nix
+++ b/pkgs/by-name/po/postman/package.nix
@@ -8,7 +8,7 @@
 
 let
   pname = "postman";
-  version = "12.20.1";
+  version = "11.119.1";
   src =
     let
       selectSystem =
@@ -25,9 +25,9 @@ let
       name = "postman-${version}.${if stdenvNoCC.hostPlatform.isLinux then "tar.gz" else "zip"}";
       url = "https://dl.pstmn.io/download/version/${version}/${system}";
       hash = selectSystem {
-        aarch64-darwin = "sha256-OmZDcsLxDzFg6k+6LKKGGL2wKXFw2Ak7ftoGcQ60osA=";
-        aarch64-linux = "sha256-0nLRlduJH4uygVIk98GH6PHY+NO0Hi21ES/6lxQxOsI=";
-        x86_64-linux = "sha256-azqnz3sTdxzDrycYAtpmgLxadEmHD2yrY0GufbcjbL8=";
+        aarch64-darwin = "sha256-EJiALiMB9xKdIrSppLaNN60g8YHoiwDAM7RgDbciwMM=";
+        aarch64-linux = "sha256-XknnklE5j/PStLF7J6RkQX+M3hbQXE/w5KVqkLzoBn0=";
+        x86_64-linux = "sha256-m6tM7jceB2jhMUDHcG2R28OruLIaQUM9wmww/7vlv6w=";
       };
     };
 
