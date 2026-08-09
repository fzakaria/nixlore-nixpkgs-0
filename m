From: "Noah765" <noah.landgraf@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.tmux-floax: 0-unstable-2024-07-24 -> 0-unstable-2026-02-24
Date: Sun, 09 Aug 2026 15:17:57 +0000
Message-ID: <550823.patch.8739ee52e994@nixpkgs.nixlore.dev>
In-Reply-To: <550823@nixpkgs.nixlore.dev>
References: <550823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550823/commits/8739ee52e994c6b365d582e5206e151be158285c
X-GitHub-Login: Noah765
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 7911b7a12bf1..04fd832cf50e 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -1009,18 +1009,21 @@ in
   tmux-floax = mkTmuxPlugin {
     pluginName = "tmux-floax";
     rtpFilePath = "floax.tmux";
-    version = "0-unstable-2024-07-24";
+    version = "0-unstable-2026-02-24";
     src = fetchFromGitHub {
       owner = "omerxx";
       repo = "tmux-floax";
-      rev = "46c0a6a8c3cf79b83d1b338f547acbbd1d306301";
-      hash = "sha256-bALZfVWcoAzcTeWwkBHhi7TzUQJicOBTNdeJh3O/Bj8=";
+      rev = "133f526793d90d2caa323c47687dd5544a2c704b";
+      hash = "sha256-9Hb9dn2qHF6KcIhtogvycX3Z0MoQrLPLCzZXtjGlPHw=";
     };
     meta = {
       description = "Floating pane for Tmux";
       homepage = "https://github.com/omerxx/tmux-floax";
       license = lib.licenses.gpl3Only;
-      maintainers = with lib.maintainers; [ redyf ];
+      maintainers = with lib.maintainers; [
+        Noah765
+        redyf
+      ];
       mainProgram = "tmux-floax";
       platforms = lib.platforms.all;
     };
