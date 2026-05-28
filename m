From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprls: adopt by hyprland team
Date: Thu, 28 May 2026 18:58:06 +0000
Message-ID: <525320.patch.b1f5b8b77db8@nixpkgs.nixlore.dev>
In-Reply-To: <525320@nixpkgs.nixlore.dev>
References: <525320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525320/commits/b1f5b8b77db89350d6b4d3ef53a1d41b058758e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprls/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hy/hyprls/package.nix b/pkgs/by-name/hy/hyprls/package.nix
index fb4354b22413..3c2fab6e0722 100644
--- a/pkgs/by-name/hy/hyprls/package.nix
+++ b/pkgs/by-name/hy/hyprls/package.nix
@@ -30,6 +30,7 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/hyprland-community/hyprls/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = [ ];
+    teams = [ lib.teams.hyprland ];
     mainProgram = "hyprls";
   };
 })
