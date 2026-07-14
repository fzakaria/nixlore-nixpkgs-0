From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.tmux-sm: 0-unstable-2026-05-14 -> 1.2.2
Date: Tue, 14 Jul 2026 00:48:22 +0000
Message-ID: <541645.patch.4fe980828b13@nixpkgs.nixlore.dev>
In-Reply-To: <541645@nixpkgs.nixlore.dev>
References: <541645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541645/commits/4fe980828b1370388d45331e4d9efb4dbaa287a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 4bc44a3dff21..3d623d46ac7f 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -1162,7 +1162,7 @@ in
 
   tmux-sm = mkTmuxPlugin {
     pluginName = "tmux-sm";
-    version = "0-unstable-2026-05-14";
+    version = "1.2.2";
     src = fetchFromGitHub {
       owner = "vimlinuz";
       repo = "tmux-sm";
