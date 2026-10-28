From: "marhas" <marhas@noreply.codeberg.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] obsidian: Fix desktop icon
Date: Wed, 28 Oct 2026 08:06:07 +0000
Message-ID: <579960.patch.29676f7820e6@nixpkgs.nixlore.dev>
In-Reply-To: <579960@nixpkgs.nixlore.dev>
References: <579960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579960/commits/29676f7820e653bd26e0717e7463385ea7ade41f
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 53e853e52716e577f390a892e04d0c8f44f25924)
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
