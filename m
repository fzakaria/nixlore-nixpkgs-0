From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.power-theme: unstable-2024-05-12 -> 1.0
Date: Fri, 26 Jun 2026 13:02:57 +0000
Message-ID: <535646.patch.cdd97375de77@nixpkgs.nixlore.dev>
In-Reply-To: <535646@nixpkgs.nixlore.dev>
References: <535646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535646/commits/cdd97375de775693762b1cc10c4a018666f6094f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index c4ae37f164e1..f2a64ddcec4c 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -732,7 +732,7 @@ in
   power-theme = mkTmuxPlugin {
     pluginName = "power";
     rtpFilePath = "tmux-power.tmux";
-    version = "unstable-2024-05-12";
+    version = "1.0";
     src = pkgs.fetchFromGitHub {
       owner = "wfxr";
       repo = "tmux-power";
