From: "Anne Douwe Bouma" <ad.bouma@247kooi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tmuxPlugins.tmux-fzf-links: add anned20 as maintainer
Date: Tue, 30 Jun 2026 14:45:48 +0000
Message-ID: <537088.patch.25d7760518b5@nixpkgs.nixlore.dev>
In-Reply-To: <537088@nixpkgs.nixlore.dev>
References: <537088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537088/commits/25d7760518b5cb484a1d72476e650975750c2ffb
X-GitHub-Login: anned20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anne Douwe Bouma <ad.bouma@247kooi.com>
---
 pkgs/misc/tmux-plugins/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 7f54041afe43..86793f7d5cd0 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -1076,6 +1076,7 @@ in
       description = "Tmux plugin to open links in fzf";
       license = lib.licenses.mit;
       platforms = lib.platforms.unix;
+      maintainers = with lib.maintainers; [ anned20 ];
     };
   };
 
