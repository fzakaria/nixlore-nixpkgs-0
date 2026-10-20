From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.online-status: 1.0.0-unstable-2017-12-14 -> 1.0.0
Date: Tue, 20 Oct 2026 04:38:07 +0000
Message-ID: <576231.patch.109c00dc5901@nixpkgs.nixlore.dev>
In-Reply-To: <576231@nixpkgs.nixlore.dev>
References: <576231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576231/commits/109c00dc59016bd6256ab38f6cc4da767a83094b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 401bd8688b95..c80635ff2dad 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -618,7 +618,7 @@ in
 
   online-status = mkTmuxPlugin {
     pluginName = "online-status";
-    version = "1.0.0-unstable-2017-12-14";
+    version = "1.0.0";
     src = fetchFromGitHub {
       owner = "tmux-plugins";
       repo = "tmux-online-status";
