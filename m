From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.ukiyo: 0-unstable-2026-02-02 -> 2.0.0
Date: Fri, 26 Jun 2026 13:10:22 +0000
Message-ID: <535651.patch.7c2139eefa76@nixpkgs.nixlore.dev>
In-Reply-To: <535651@nixpkgs.nixlore.dev>
References: <535651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535651/commits/7c2139eefa7676dd1f16fbc726030588770afac0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index c4ae37f164e1..7a785d60fb1f 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -451,7 +451,7 @@ in
 
   ukiyo = mkTmuxPlugin {
     pluginName = "ukiyo";
-    version = "0-unstable-2026-02-02";
+    version = "2.0.0";
     src = fetchFromGitHub {
       owner = "Nybkox";
       repo = "tmux-ukiyo";
