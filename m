From: "Username404-59" <w.iron.zombie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprlandPlugins.hypr-dynamic-cursors: disable nixpkgs-update for now
Date: Sun, 18 Oct 2026 01:06:19 +0000
Message-ID: <575456.patch.b8315e4803f6@nixpkgs.nixlore.dev>
In-Reply-To: <575456@nixpkgs.nixlore.dev>
References: <575456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575456/commits/b8315e4803f67080d35694eeba2af93a866d6ffc
X-GitHub-Login: Username404-59
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix             | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix
index 8412f33f5f9b..30f528920e2f 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix
@@ -27,6 +27,7 @@ mkHyprlandPlugin {
     runHook postInstall
   '';
 
+  # nixpkgs-update: no auto update
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
