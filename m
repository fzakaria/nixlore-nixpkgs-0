From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.tmux-sm: 0-unstable-2026-06-06 -> 1.2.2
Date: Thu, 23 Jul 2026 04:24:42 +0000
Message-ID: <544765.patch.0288e47adb7e@nixpkgs.nixlore.dev>
In-Reply-To: <544765@nixpkgs.nixlore.dev>
References: <544765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544765/commits/0288e47adb7e01c92cd03ddef7b40257c65997d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 7911b7a12bf1..f15ef2aa0ba3 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -1162,7 +1162,7 @@ in
 
   tmux-sm = mkTmuxPlugin {
     pluginName = "tmux-sm";
-    version = "0-unstable-2026-06-06";
+    version = "1.2.2";
     src = fetchFromGitHub {
       owner = "vimlinuz";
       repo = "tmux-sm";
