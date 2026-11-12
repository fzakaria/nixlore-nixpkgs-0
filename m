From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libretro.hatari: fix license
Date: Thu, 12 Nov 2026 13:46:52 +0000
Message-ID: <587204.patch.37466fd5f9a1@nixpkgs.nixlore.dev>
In-Reply-To: <587204@nixpkgs.nixlore.dev>
References: <587204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587204/commits/37466fd5f9a171d0f55172bb0675bdb33c1e891d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sources are licensed under "the GNU General Public License,
version 2 or at your option any later version".

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libretroPackages/cores/hatari.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/hatari.nix b/pkgs/by-name/li/libretroPackages/cores/hatari.nix
index 4ac3e6df4854..146ee7bc78d4 100644
--- a/pkgs/by-name/li/libretroPackages/cores/hatari.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/hatari.nix
@@ -37,6 +37,6 @@ mkLibretroCore {
   meta = {
     description = "Port of Hatari to libretro";
     homepage = "https://github.com/libretro/hatari";
-    license = lib.licenses.gpl2Only;
+    license = lib.licenses.gpl2Plus;
   };
 }
