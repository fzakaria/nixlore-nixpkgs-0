From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pokego: add yvnth as maintainer
Date: Sun, 13 Sep 2026 13:45:23 +0000
Message-ID: <562893.patch.6aa847a64844@nixpkgs.nixlore.dev>
In-Reply-To: <562893@nixpkgs.nixlore.dev>
References: <562893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562893/commits/6aa847a64844b106940c5bfcc5695bbc759d3ec5
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pokego/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/pokego/package.nix b/pkgs/by-name/po/pokego/package.nix
index 66b273fd1a72..41f961839fe7 100644
--- a/pkgs/by-name/po/pokego/package.nix
+++ b/pkgs/by-name/po/pokego/package.nix
@@ -54,6 +54,6 @@ buildGo127Module (finalAttrs: {
     license = lib.licenses.gpl3Only;
     mainProgram = "pokego";
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ yvnth ];
   };
 })
