From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.logging: unstable-2019-04-19 -> 2.1.0
Date: Fri, 26 Jun 2026 13:32:54 +0000
Message-ID: <535670.patch.d7a6bee5aeb9@nixpkgs.nixlore.dev>
In-Reply-To: <535670@nixpkgs.nixlore.dev>
References: <535670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535670/commits/d7a6bee5aeb9bc67138e81446ba59c4182b7ce81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index c4ae37f164e1..c2a3eff21e2b 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -507,7 +507,7 @@ in
 
   logging = mkTmuxPlugin {
     pluginName = "logging";
-    version = "unstable-2019-04-19";
+    version = "2.1.0";
     src = fetchFromGitHub {
       owner = "tmux-plugins";
       repo = "tmux-logging";
