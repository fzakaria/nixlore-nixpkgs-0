From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam-art-manager: 3.31.0 -> 3.32.0
Date: Mon, 30 Nov 2026 14:40:42 +0000
Message-ID: <595592.patch.22e398ca96b4@nixpkgs.nixlore.dev>
In-Reply-To: <595592@nixpkgs.nixlore.dev>
References: <595592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595592/commits/22e398ca96b43065fc2b145bcaed6f0431102505
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam-art-manager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/steam-art-manager/package.nix b/pkgs/by-name/st/steam-art-manager/package.nix
index 64afec53b017..8c0a4c3a1002 100644
--- a/pkgs/by-name/st/steam-art-manager/package.nix
+++ b/pkgs/by-name/st/steam-art-manager/package.nix
@@ -6,10 +6,10 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "steam-art-manager";
-  version = "3.31.0";
+  version = "3.32.0";
   src = fetchurl {
     url = "https://github.com/Tormak9970/Steam-Art-Manager/releases/download/v${finalAttrs.version}/steam-art-manager.AppImage";
-    hash = "sha256-30hBqHgMVELi42CuS2kzL2w9O/J1CrDMeu5ajEKUaVo=";
+    hash = "sha256-a2CsX3xwEar6ZnE0/W6MF5LG6FLhQCPLjNroGTL75gY=";
   };
 
   extraInstallCommands = ''
