From: "Jiatao Liang" <jtliang24@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obsidian: add startupWMClass to desktop item
Date: Wed, 19 Aug 2026 20:54:40 +0000
Message-ID: <554467.patch.065a2e86ec56@nixpkgs.nixlore.dev>
In-Reply-To: <554467@nixpkgs.nixlore.dev>
References: <554467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554467/commits/065a2e86ec563a3c865c2f6db5f8235d4f44b469
X-GitHub-Login: jtliang24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allows the application launcher to properly associate windows with the
launch icon correctly
---
 pkgs/by-name/ob/obsidian/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
index 844af6d69a7c..6c2ed2aa02ed 100644
--- a/pkgs/by-name/ob/obsidian/package.nix
+++ b/pkgs/by-name/ob/obsidian/package.nix
@@ -65,6 +65,7 @@ let
   desktopItem = makeDesktopItem {
     name = "obsidian";
     desktopName = "Obsidian";
+    startupWMClass = "md.Obsidian";
     comment = "Knowledge base";
     icon = "obsidian";
     exec = "obsidian %u";
