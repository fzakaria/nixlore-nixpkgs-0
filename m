From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.hailo1x: restrict meta.platforms
Date: Thu, 26 Nov 2026 09:19:56 +0000
Message-ID: <593510.patch.c86f6b60c122@nixpkgs.nixlore.dev>
In-Reply-To: <593510@nixpkgs.nixlore.dev>
References: <593510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593510/commits/c86f6b60c122232b4b8c63a8ec96cb5ac71db65f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 57a9248b51f537e1fec61d0af8f12636a8d7e8fe)
---
 pkgs/os-specific/linux/hailo1x/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/hailo1x/default.nix b/pkgs/os-specific/linux/hailo1x/default.nix
index e24bf115fe98..957fef67fbde 100644
--- a/pkgs/os-specific/linux/hailo1x/default.nix
+++ b/pkgs/os-specific/linux/hailo1x/default.nix
@@ -47,6 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ hexa ];
     mainProgram = "hailort-drivers";
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.linux;
   };
 })
