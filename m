From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.open: unstable-2019-12-02 -> 3.0.0
Date: Fri, 26 Jun 2026 12:57:36 +0000
Message-ID: <535640.patch.e9efff3f29e4@nixpkgs.nixlore.dev>
In-Reply-To: <535640@nixpkgs.nixlore.dev>
References: <535640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535640/commits/e9efff3f29e4ea7433b00cbc9004f85ae386b8b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index c4ae37f164e1..7d531f5092a8 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -632,7 +632,7 @@ in
 
   open = mkTmuxPlugin {
     pluginName = "open";
-    version = "unstable-2019-12-02";
+    version = "3.0.0";
     src = fetchFromGitHub {
       owner = "tmux-plugins";
       repo = "tmux-open";
