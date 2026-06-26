From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.vim-tmux-navigator: unstable-2025-07-15 -> 1.0
Date: Fri, 26 Jun 2026 13:03:52 +0000
Message-ID: <535647.patch.a2a1101c5490@nixpkgs.nixlore.dev>
In-Reply-To: <535647@nixpkgs.nixlore.dev>
References: <535647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535647/commits/a2a1101c54908d4d186107043ffdde41ab23181d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index c4ae37f164e1..8eac6637c581 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -1275,7 +1275,7 @@ in
   vim-tmux-navigator = mkTmuxPlugin {
     pluginName = "vim-tmux-navigator";
     rtpFilePath = "vim-tmux-navigator.tmux";
-    version = "unstable-2025-07-15";
+    version = "1.0";
     src = fetchFromGitHub {
       owner = "christoomey";
       repo = "vim-tmux-navigator";
