From: "Jiatao Liang" <jtliang24@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obsidian: add startupWMClass to desktop item
Date: Sat, 22 Aug 2026 00:29:27 +0000
Message-ID: <555257.patch.34569711b75a@nixpkgs.nixlore.dev>
In-Reply-To: <555257@nixpkgs.nixlore.dev>
References: <555257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555257/commits/34569711b75a5224376e61bb5a17a7263408cc23
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allows the application launcher to properly associate windows with the
launch icon correctly

(cherry picked from commit 065a2e86ec563a3c865c2f6db5f8235d4f44b469)
---
 pkgs/by-name/ob/obsidian/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
index 33169fc7ba8e..33a62ae50729 100644
--- a/pkgs/by-name/ob/obsidian/package.nix
+++ b/pkgs/by-name/ob/obsidian/package.nix
@@ -68,6 +68,7 @@ let
   desktopItem = makeDesktopItem {
     name = "obsidian";
     desktopName = "Obsidian";
+    startupWMClass = "md.Obsidian";
     comment = "Knowledge base";
     icon = "obsidian";
     exec = "obsidian %u";
