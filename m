From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.tmux-toggle-popup: 0.5.1 -> 0.5.2
Date: Tue, 20 Oct 2026 05:05:10 +0000
Message-ID: <576239.patch.fc73a1163b6d@nixpkgs.nixlore.dev>
In-Reply-To: <576239@nixpkgs.nixlore.dev>
References: <576239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576239/commits/fc73a1163b6d39147c135ac7f6e2dfa5aa69fc78
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 401bd8688b95..0541cdb564ab 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -1347,12 +1347,12 @@ in
   tmux-toggle-popup = mkTmuxPlugin rec {
     pluginName = "tmux-toggle-popup";
     rtpFilePath = "toggle-popup.tmux";
-    version = "0.5.1";
+    version = "0.5.2";
     src = fetchFromGitHub {
       owner = "loichyan";
       repo = "tmux-toggle-popup";
       tag = "v${version}";
-      hash = "sha256-daUCkt1Np8ZYvLc3Bx0HvhnI988q7lIayJju/GB6Klw=";
+      hash = "sha256-HKGtcTILJvrtCvN8H21QtSnKbwQHhhbR3VzINbFGTr4=";
     };
     meta = {
       homepage = "https://github.com/loichyan/tmux-toggle-popup";
