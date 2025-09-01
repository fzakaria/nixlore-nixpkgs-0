From: "phucisstupid" <125681538+phucisstupid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.pomodoro-plus: init at unstable-2025-03-12
Date: Mon, 01 Sep 2025 11:49:30 +0000
Message-ID: <439156.patch.f4ac4bb4e8c8@nixpkgs.nixlore.dev>
In-Reply-To: <439156@nixpkgs.nixlore.dev>
References: <439156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439156/commits/f4ac4bb4e8c810e798b3fde0acc56dab569eef04
X-GitHub-Login: phucisstupid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 9eefc01cd093..e10070b55e50 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -613,6 +613,17 @@ in
     '';
   };
 
+  pomodoro-plus = mkTmuxPlugin {
+    pluginName = "pomodoro-plus";
+    version = "unstable-2025-03-12";
+    src = fetchFromGitHub {
+      owner = "olimorris";
+      repo = "tmux-pomodoro-plus";
+      rev = "f1b76b760157f4521d5c05ec64ac70ecd34cfb46";
+      hash = "sha256-pWnfq2yAy9PkXatxto9eRPczoyrNEpA6l9683Q0gWQA=";
+    };
+  };
+
   power-theme = mkTmuxPlugin {
     pluginName = "power";
     rtpFilePath = "tmux-power.tmux";
