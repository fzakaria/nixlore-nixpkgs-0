From: "Nikhil Singh" <nikhil@semi.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.minimal-tmux-status: 0-unstable-2025-06-04 -> 0-unstable-2026-09-07
Date: Mon, 07 Sep 2026 10:13:57 +0000
Message-ID: <560824.patch.3d3e2f647712@nixpkgs.nixlore.dev>
In-Reply-To: <560824@nixpkgs.nixlore.dev>
References: <560824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560824/commits/3d3e2f6477121e58a068552944cfed3d14743755
X-GitHub-Login: semi710
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 7911b7a12bf1..491fb58ef24d 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -522,12 +522,12 @@ in
   minimal-tmux-status = mkTmuxPlugin {
     pluginName = "minimal-tmux-status";
     rtpFilePath = "minimal.tmux";
-    version = "0-unstable-2025-06-04";
+    version = "0-unstable-2026-09-07";
     src = fetchFromGitHub {
       owner = "semi710";
       repo = "minimal-tmux-status";
-      rev = "de2bb049a743e0f05c08531a0461f7f81da0fc72";
-      hash = "sha256-0gXtFVan+Urb79AjFOjHdjl3Q73m8M3wFSo3ZhjxcBA=";
+      rev = "4e6fa277e6e3aa0bd7849012ecd6b70258627920";
+      hash = "sha256-4JE+08Ppb/OcIWKWeH0mjp7bO2SCosVHWTJ/fEwt1QU=";
     };
     meta = {
       description = "Minimal tmux status line plugin with prefix key indicator";
@@ -537,7 +537,7 @@ in
         quickly identify the prefix state. Designed to be minimal in appearance and dependencies, it is ideal for users
         who want essential information without clutter.
       '';
-      homepage = "https://github.com/semi710/minimal-tmux-status.git";
+      homepage = "https://github.com/semi710/minimal-tmux-status";
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
         semi710
