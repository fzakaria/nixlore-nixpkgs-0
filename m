From: "Ephemeral" <theephemeral.txt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] waybar-lyric: add myself as maintainer
Date: Sun, 21 Dec 2025 10:41:08 +0000
Message-ID: <472931.patch.f0f3420a3209@nixpkgs.nixlore.dev>
In-Reply-To: <472931@nixpkgs.nixlore.dev>
References: <472931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472931/commits/f0f3420a3209e0034df106ef7a95cd8567e9c700
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm the upstream maintainer of this package. I want to maintain this
package as some build features are missing.
---
 pkgs/by-name/wa/waybar-lyric/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/waybar-lyric/package.nix b/pkgs/by-name/wa/waybar-lyric/package.nix
index 046aa48bedcb..5e21e5722495 100644
--- a/pkgs/by-name/wa/waybar-lyric/package.nix
+++ b/pkgs/by-name/wa/waybar-lyric/package.nix
@@ -34,7 +34,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/Nadim147c/waybar-lyric";
     license = lib.licenses.agpl3Only;
     mainProgram = "waybar-lyric";
-    maintainers = with lib.maintainers; [ vanadium5000 ];
+    maintainers = with lib.maintainers; [
+      Nadim147c
+      vanadium5000
+    ];
     platforms = lib.platforms.linux;
   };
 })
