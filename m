From: "Viena" <169875752+devnchill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tmuxplugin-gruvbox: add viena as maintainer
Date: Tue, 12 May 2026 04:17:40 +0000
Message-ID: <519243.patch.fcb6d3e29a7d@nixpkgs.nixlore.dev>
In-Reply-To: <519243@nixpkgs.nixlore.dev>
References: <519243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519243/commits/fcb6d3e29a7d2f3a775cb0b60f2fff78340ab18f
X-GitHub-Login: devnchill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index b1f63011bbfe..443d94c1d33a 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -379,6 +379,13 @@ in
       tag = "v${version}";
       hash = "sha256-TuWPw6sk61k7GnHwN2zH6x6mGurTHiA9f0E6NJfMa6g=";
     };
+    meta = {
+      homepage = "https://github.com/egel/tmux-gruvbox";
+      description = "Gruvbox colorscheme for Tmux";
+      license = lib.licenses.gpl3Only;
+      platforms = lib.platforms.unix;
+      maintainers = with lib.maintainers; [ viena ];
+    };
   };
 
   harpoon = mkTmuxPlugin {
