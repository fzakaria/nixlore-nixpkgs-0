From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.tmux-sm: 0-unstable-2026-05-14 -> 1.2.0
Date: Fri, 26 Jun 2026 13:10:48 +0000
Message-ID: <535652.patch.310d48897600@nixpkgs.nixlore.dev>
In-Reply-To: <535652@nixpkgs.nixlore.dev>
References: <535652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535652/commits/310d48897600ef43ec675df56ba4be1c8fff03df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index c4ae37f164e1..802d1ff1fc8d 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -1162,7 +1162,7 @@ in
 
   tmux-sm = mkTmuxPlugin {
     pluginName = "tmux-sm";
-    version = "0-unstable-2026-05-14";
+    version = "1.2.0";
     src = fetchFromGitHub {
       owner = "vimlinuz";
       repo = "tmux-sm";
