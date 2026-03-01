From: "luojiyin" <luojiyin@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] fix: typo appropiate -> appropriate in hyprland.nix
Date: Sun, 01 Mar 2026 06:02:37 +0000
Message-ID: <495442.patch.7657df77ac72@nixpkgs.nixlore.dev>
In-Reply-To: <495442@nixpkgs.nixlore.dev>
References: <495442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495442/commits/7657df77ac725bc0c8549c9bff94569fb84cb371
X-GitHub-Login: luojiyin1987
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/hyprland.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
index 59ca38e173a4..44aedc3d248e 100644
--- a/nixos/modules/programs/wayland/hyprland.nix
+++ b/nixos/modules/programs/wayland/hyprland.nix
@@ -56,7 +56,7 @@ in
       description = ''
         Launch Hyprland with the UWSM (Universal Wayland Session Manager) session manager.
         This has improved systemd support and is recommended for most users.
-        This automatically starts appropiate targets like `graphical-session.target`,
+        This automatically starts appropriate targets like `graphical-session.target`,
         and `wayland-session@Hyprland.target`.
 
         ::: {.note}
