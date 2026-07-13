From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.session-wizard: 1.4.0 -> 1.6.2
Date: Mon, 13 Jul 2026 11:56:05 +0000
Message-ID: <541419.patch.4df515aabe6f@nixpkgs.nixlore.dev>
In-Reply-To: <541419@nixpkgs.nixlore.dev>
References: <541419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541419/commits/4df515aabe6f8ba61d12f0e0ec9962876d95fc8b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 0541cdb564ab..a33fb0e48bad 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -871,12 +871,12 @@ in
   session-wizard = mkTmuxPlugin rec {
     pluginName = "session-wizard";
     rtpFilePath = "session-wizard.tmux";
-    version = "1.4.0";
+    version = "1.6.2";
     src = pkgs.fetchFromGitHub {
       owner = "27medkamal";
       repo = "tmux-session-wizard";
       rev = "V${version}";
-      hash = "sha256-mLpZQSo8nildawsPxGwkcETNwlRq6O1pfy/VusMNMaw=";
+      hash = "sha256-Yqz84sMi1jxNgh/fyQajdD7SJTzxbSPMqNqVLAsEDYA=";
     };
     meta = {
       homepage = "https://github.com/27medkamal/tmux-session-wizard";
