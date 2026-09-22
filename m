From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.tmux-tpad: 0.3.0 -> 0.3.1
Date: Tue, 22 Sep 2026 21:19:22 +0000
Message-ID: <566010.patch.1829c7079c83@nixpkgs.nixlore.dev>
In-Reply-To: <566010@nixpkgs.nixlore.dev>
References: <566010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566010/commits/1829c7079c838a1168685c1fdaae0463ebaed39e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 3212694eaa01..58f45056242f 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -1366,12 +1366,12 @@ in
   tmux-tpad = mkTmuxPlugin {
     pluginName = "tmux-tpad";
     rtpFilePath = "tpad.tmux";
-    version = "0.3.0";
+    version = "0.3.1";
     src = fetchFromGitHub {
       owner = "Subbeh";
       repo = "tmux-tpad";
-      rev = "v0.3.0";
-      hash = "sha256-w1eNg6n5JEWcKT7hCr3nFPe01kW3PwGBx8sdtfFojvk=";
+      rev = "v0.3.1";
+      hash = "sha256-+D0BGqzofyw7fzTB/1XVfFB5nSzBuv+XIUz8x1Uvhf4=";
     };
     meta = {
       homepage = "https://github.com/Subbeh/tmux-tpad";
