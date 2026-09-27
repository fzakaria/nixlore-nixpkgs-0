From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dosfstools: fix license
Date: Sun, 27 Sep 2026 20:30:51 +0000
Message-ID: <567632.patch.b9a3267a1d48@nixpkgs.nixlore.dev>
In-Reply-To: <567632@nixpkgs.nixlore.dev>
References: <567632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567632/commits/b9a3267a1d48140c69a47d4bb09ca75d8ef6fab9
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream uses the GPL-3.0-or-later header in the files
---
 pkgs/by-name/do/dosfstools/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dosfstools/package.nix b/pkgs/by-name/do/dosfstools/package.nix
index 225f072598b9..1397ce3d5585 100644
--- a/pkgs/by-name/do/dosfstools/package.nix
+++ b/pkgs/by-name/do/dosfstools/package.nix
@@ -64,6 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Utilities for creating and checking FAT and VFAT file systems";
     homepage = "https://github.com/dosfstools/dosfstools";
     platforms = lib.platforms.unix;
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Plus;
   };
 })
