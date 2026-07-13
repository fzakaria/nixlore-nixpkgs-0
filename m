From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.nord: 0.3.0-unstable-2023-03-03 -> 0.3.0
Date: Mon, 13 Jul 2026 06:36:33 +0000
Message-ID: <541331.patch.f339a7b264a4@nixpkgs.nixlore.dev>
In-Reply-To: <541331@nixpkgs.nixlore.dev>
References: <541331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541331/commits/f339a7b264a4aaf021a6476114f8dafed9ad31ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 4bc44a3dff21..97639eddbc19 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -580,7 +580,7 @@ in
 
   nord = mkTmuxPlugin {
     pluginName = "nord";
-    version = "0.3.0-unstable-2023-03-03";
+    version = "0.3.0";
     src = pkgs.fetchFromGitHub {
       owner = "nordtheme";
       repo = "tmux";
