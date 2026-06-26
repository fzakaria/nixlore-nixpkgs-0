From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.fzf-tmux-url: unstable-2024-04-14 -> legacy
Date: Fri, 26 Jun 2026 12:49:15 +0000
Message-ID: <535634.patch.0dea4a39196e@nixpkgs.nixlore.dev>
In-Reply-To: <535634@nixpkgs.nixlore.dev>
References: <535634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535634/commits/0dea4a39196e1f1380f0db2c3a20402ed9b969b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index c4ae37f164e1..0ab3ef091f27 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -373,7 +373,7 @@ in
   fzf-tmux-url = mkTmuxPlugin {
     pluginName = "fzf-tmux-url";
     rtpFilePath = "fzf-url.tmux";
-    version = "unstable-2024-04-14";
+    version = "legacy";
     src = fetchFromGitHub {
       owner = "wfxr";
       repo = "tmux-fzf-url";
