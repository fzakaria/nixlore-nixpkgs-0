From: "Anne Douwe Bouma" <ad.bouma@247kooi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tmuxPlugins.tmux-fzf-links: init at 1.4.16
Date: Tue, 30 Jun 2026 14:45:47 +0000
Message-ID: <537088.patch.0ff4b6895e42@nixpkgs.nixlore.dev>
In-Reply-To: <537088@nixpkgs.nixlore.dev>
References: <537088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537088/commits/0ff4b6895e428ef8f9bd00141ce1b2b48a26f565
X-GitHub-Login: anned20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anne Douwe Bouma <ad.bouma@247kooi.com>
---
 pkgs/misc/tmux-plugins/default.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 3ee51f489581..7f54041afe43 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -1061,6 +1061,24 @@ in
     };
   };
 
+  tmux-fzf-links = mkTmuxPlugin {
+    pluginName = "tmux-fzf-links";
+    rtpFilePath = "fzf-links.tmux";
+    version = "1.4.16";
+    src = fetchFromGitHub {
+      owner = "alberti42";
+      repo = "tmux-fzf-links";
+      rev = "1.4.16";
+      hash = "sha256-KzqdB5JmWFUI95iwlB91KH/zrFNhB4RP6DAi4By6KUE=";
+    };
+    meta = {
+      homepage = "https://github.com/alberti42/tmux-fzf-links";
+      description = "Tmux plugin to open links in fzf";
+      license = lib.licenses.mit;
+      platforms = lib.platforms.unix;
+    };
+  };
+
   tmux-powerline = mkTmuxPlugin {
     pluginName = "powerline";
     version = "3.0.0";
