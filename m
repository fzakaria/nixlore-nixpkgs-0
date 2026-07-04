From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.tmux-sm: 0-unstable-2026-05-14 -> 1.2.2
Date: Sat, 04 Jul 2026 18:29:36 +0000
Message-ID: <538456.patch.f175cea49ccc@nixpkgs.nixlore.dev>
In-Reply-To: <538456@nixpkgs.nixlore.dev>
References: <538456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538456/commits/f175cea49ccc1c0e4352cb51a00b502ce779aefb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 3ee51f489581..36dcf2e8be83 100644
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
