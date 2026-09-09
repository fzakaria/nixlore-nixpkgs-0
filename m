From: "Jiatao Liang" <jtliang24@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obsidian: fix startupWMClass
Date: Wed, 09 Sep 2026 19:36:08 +0000
Message-ID: <561709.patch.1de4d413928c@nixpkgs.nixlore.dev>
In-Reply-To: <561709@nixpkgs.nixlore.dev>
References: <561709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561709/commits/1de4d413928c3bfb58512223230af55b2602c709
X-GitHub-Login: jtliang24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obsidian/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
index 03142ef5dfbe..e4982edfa1aa 100644
--- a/pkgs/by-name/ob/obsidian/package.nix
+++ b/pkgs/by-name/ob/obsidian/package.nix
@@ -65,7 +65,7 @@ let
   desktopItem = makeDesktopItem {
     name = "obsidian";
     desktopName = "Obsidian";
-    startupWMClass = "md.Obsidian";
+    startupWMClass = "md.obsidian.Obsidian";
     comment = "Knowledge base";
     icon = "obsidian";
     exec = "obsidian %u";
