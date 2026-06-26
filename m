From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.copycat: unstable-2020-01-09 -> 3.0.0
Date: Fri, 26 Jun 2026 13:14:33 +0000
Message-ID: <535653.patch.a7900441ab1c@nixpkgs.nixlore.dev>
In-Reply-To: <535653@nixpkgs.nixlore.dev>
References: <535653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535653/commits/a7900441ab1c37c167ddc98c55deeedc9548db2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index c4ae37f164e1..1b77dfd0e544 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -196,7 +196,7 @@ in
 
   copycat = mkTmuxPlugin {
     pluginName = "copycat";
-    version = "unstable-2020-01-09";
+    version = "3.0.0";
     src = fetchFromGitHub {
       owner = "tmux-plugins";
       repo = "tmux-copycat";
