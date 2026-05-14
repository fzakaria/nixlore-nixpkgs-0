From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] hyprshutdown: add meta.changelog
Date: Thu, 14 May 2026 19:48:54 +0000
Message-ID: <520184.patch.9cb94ca89a22@nixpkgs.nixlore.dev>
In-Reply-To: <520184@nixpkgs.nixlore.dev>
References: <520184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520184/commits/9cb94ca89a22e38a8c810b02d4c42df401a154f4
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprshutdown/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hy/hyprshutdown/package.nix b/pkgs/by-name/hy/hyprshutdown/package.nix
index b2fcc788c7a3..37d2a123203e 100644
--- a/pkgs/by-name/hy/hyprshutdown/package.nix
+++ b/pkgs/by-name/hy/hyprshutdown/package.nix
@@ -54,6 +54,7 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "A graceful shutdown utility for Hyprland";
     homepage = "https://github.com/hyprwm/hyprshutdown";
+    changelog = "https://github.com/hyprwm/hyprshutdown/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.mithicspirit ];
     teams = [ lib.teams.hyprland ];
