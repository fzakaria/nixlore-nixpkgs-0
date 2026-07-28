From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kirimoto: 4.7.1 -> 4.7.2
Date: Tue, 28 Jul 2026 02:02:08 +0000
Message-ID: <546519.patch.3993a8ce88d3@nixpkgs.nixlore.dev>
In-Reply-To: <546519@nixpkgs.nixlore.dev>
References: <546519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546519/commits/3993a8ce88d38567094737165a2d83d309c6a3b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kirimoto/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kirimoto/package.nix b/pkgs/by-name/ki/kirimoto/package.nix
index 292b05cf645f..0e0252bccc61 100644
--- a/pkgs/by-name/ki/kirimoto/package.nix
+++ b/pkgs/by-name/ki/kirimoto/package.nix
@@ -5,12 +5,12 @@
 }:
 
 let
-  version = "4.7.1";
+  version = "4.7.2";
   pname = "kirimoto";
 
   src = fetchurl {
     url = "https://github.com/GridSpace/grid-apps/releases/download/${version}/KiriMoto-linux-x86_64.AppImage";
-    hash = "sha256-qFvPuzoH/QsOA4WgBTn5t8Pkto3Sg5h+VSmFn7aEtR8=";
+    hash = "sha256-kf0dy/VelirxBHq0e593c/PM0hurvJqOh1VkDndzNFA=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
