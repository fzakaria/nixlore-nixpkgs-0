From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.tmux-tpad: 0.3.1 -> 0.4.0
Date: Sat, 03 Oct 2026 08:18:26 +0000
Message-ID: <569705.patch.9a9e8fb00ecb@nixpkgs.nixlore.dev>
In-Reply-To: <569705@nixpkgs.nixlore.dev>
References: <569705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569705/commits/9a9e8fb00ecb964e3fd8ae0d891b78d039a0092b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 58f45056242f..d4a079277292 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -1366,12 +1366,12 @@ in
   tmux-tpad = mkTmuxPlugin {
     pluginName = "tmux-tpad";
     rtpFilePath = "tpad.tmux";
-    version = "0.3.1";
+    version = "0.4.0";
     src = fetchFromGitHub {
       owner = "Subbeh";
       repo = "tmux-tpad";
-      rev = "v0.3.1";
-      hash = "sha256-+D0BGqzofyw7fzTB/1XVfFB5nSzBuv+XIUz8x1Uvhf4=";
+      rev = "v0.4.0";
+      hash = "sha256-VSQJKKAL0iMq7RXlZGaiidT/ABVsgUY/TbjRUFMN7KE=";
     };
     meta = {
       homepage = "https://github.com/Subbeh/tmux-tpad";
