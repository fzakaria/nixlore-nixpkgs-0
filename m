From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-icons, nix-info, xterm: add kamadorueda to maintainers
Date: Sun, 18 Oct 2026 08:25:15 +0000
Message-ID: <575525.patch.55105341857e@nixpkgs.nixlore.dev>
In-Reply-To: <575525@nixpkgs.nixlore.dev>
References: <575525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575525/commits/55105341857ef71f5d1b23eee949a2979ea5dfad
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ni/nixos-icons/package.nix | 2 +-
 pkgs/by-name/xt/xterm/package.nix       | 1 +
 pkgs/tools/nix/info/default.nix         | 1 +
 3 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-icons/package.nix b/pkgs/by-name/ni/nixos-icons/package.nix
index 66522596a6ef..78ed83bbb6b1 100644
--- a/pkgs/by-name/ni/nixos-icons/package.nix
+++ b/pkgs/by-name/ni/nixos-icons/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Icons of the Nix logo, in Freedesktop Icon Directory Layout";
     homepage = "https://github.com/NixOS/nixos-artwork";
     license = lib.licenses.cc-by-40;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.kamadorueda ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
index 20ff4cec75d2..0bef0795ac1b 100644
--- a/pkgs/by-name/xt/xterm/package.nix
+++ b/pkgs/by-name/xt/xterm/package.nix
@@ -135,5 +135,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = with lib.platforms; linux ++ darwin;
     changelog = "https://invisible-island.net/xterm/xterm.log.html#xterm_${finalAttrs.version}";
     mainProgram = "xterm";
+    maintainers = [ lib.maintainers.kamadorueda ];
   };
 })
diff --git a/pkgs/tools/nix/info/default.nix b/pkgs/tools/nix/info/default.nix
index ea8d28827222..6edebfb049de 100644
--- a/pkgs/tools/nix/info/default.nix
+++ b/pkgs/tools/nix/info/default.nix
@@ -57,5 +57,6 @@ stdenv.mkDerivation {
   meta = {
     platforms = lib.platforms.all;
     license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.kamadorueda ];
   };
 }
