From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.tmux-powerline: 3.0.0 -> 4.0.0
Date: Fri, 26 Jun 2026 13:00:29 +0000
Message-ID: <535644.patch.54a447b9f369@nixpkgs.nixlore.dev>
In-Reply-To: <535644@nixpkgs.nixlore.dev>
References: <535644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535644/commits/54a447b9f3695727e581c8337c4490e6ad43f18a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index d4a079277292..add6404d33f9 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -1063,7 +1063,7 @@ in
 
   tmux-powerline = mkTmuxPlugin {
     pluginName = "powerline";
-    version = "3.0.0";
+    version = "4.0.0";
     src = fetchFromGitHub {
       owner = "erikw";
       repo = "tmux-powerline";
