From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libretro-shaders-slang: add libretro team
Date: Mon, 30 Nov 2026 04:33:02 +0000
Message-ID: <595375.patch.25014c17a126@nixpkgs.nixlore.dev>
In-Reply-To: <595375@nixpkgs.nixlore.dev>
References: <595375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595375/commits/25014c17a1263092bc0491fd0480e419c4d3cf7d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/libretro-shaders-slang/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libretro-shaders-slang/package.nix b/pkgs/by-name/li/libretro-shaders-slang/package.nix
index 6cdc37f62db3..31c93af6f40e 100644
--- a/pkgs/by-name/li/libretro-shaders-slang/package.nix
+++ b/pkgs/by-name/li/libretro-shaders-slang/package.nix
@@ -28,6 +28,7 @@ stdenvNoCC.mkDerivation {
     homepage = "https://github.com/libretro/slang-shaders";
     license = lib.licenses.gpl3Only;
     maintainers = [ lib.maintainers.nadiaholmquist ];
+    teams = [ lib.teams.libretro ];
     platforms = lib.platforms.all;
   };
 }
