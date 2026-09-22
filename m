From: "marhas" <marhas@noreply.codeberg.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obsidian: Fix desktop icon
Date: Tue, 22 Sep 2026 14:46:44 +0000
Message-ID: <565878.patch.53e853e52716@nixpkgs.nixlore.dev>
In-Reply-To: <565878@nixpkgs.nixlore.dev>
References: <565878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565878/commits/53e853e52716e577f390a892e04d0c8f44f25924
X-GitHub-Login: marcelhas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obsidian/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
index e4982edfa1aa..cde212b75b04 100644
--- a/pkgs/by-name/ob/obsidian/package.nix
+++ b/pkgs/by-name/ob/obsidian/package.nix
@@ -63,7 +63,7 @@ let
   };
 
   desktopItem = makeDesktopItem {
-    name = "obsidian";
+    name = "md.obsidian.Obsidian";
     desktopName = "Obsidian";
     startupWMClass = "md.obsidian.Obsidian";
     comment = "Knowledge base";
