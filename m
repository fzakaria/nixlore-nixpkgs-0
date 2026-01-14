From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hyprland: remove git from buildInputs
Date: Wed, 14 Jan 2026 14:57:30 +0000
Message-ID: <480056.patch.cd2b6190335f@nixpkgs.nixlore.dev>
In-Reply-To: <480056@nixpkgs.nixlore.dev>
References: <480056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480056/commits/cd2b6190335f18ce90bf21561f0a793d9dc6fb5b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A common configurePhase stderr line was printed that might have
requested it, but it is not really needed.
---
 pkgs/by-name/hy/hyprland/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index 6fb149c7fb6f..8810cc91cff4 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -12,7 +12,6 @@
   binutils,
   cairo,
   epoll-shim,
-  git,
   glaze,
   hyprcursor,
   hyprgraphics,
@@ -152,7 +151,6 @@ customStdenv.mkDerivation (finalAttrs: {
       aquamarine
       cairo
       glaze
-      git
       hyprcursor.dev
       hyprgraphics
       hyprlang
