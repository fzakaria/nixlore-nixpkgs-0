From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.continuum: unstable-2022-01-25 -> 3.1.0
Date: Fri, 26 Jun 2026 13:00:04 +0000
Message-ID: <535643.patch.4e9e454a8624@nixpkgs.nixlore.dev>
In-Reply-To: <535643@nixpkgs.nixlore.dev>
References: <535643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535643/commits/4e9e454a86244c52ada4a46165142d9307ce9c30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index c4ae37f164e1..c59d684f265b 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -142,7 +142,7 @@ in
 
   continuum = mkTmuxPlugin {
     pluginName = "continuum";
-    version = "unstable-2022-01-25";
+    version = "3.1.0";
     src = fetchFromGitHub {
       owner = "tmux-plugins";
       repo = "tmux-continuum";
