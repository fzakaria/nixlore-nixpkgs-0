From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lx-music-desktop: format
Date: Mon, 22 Dec 2025 02:57:26 +0000
Message-ID: <473149.patch.f0017d087568@nixpkgs.nixlore.dev>
In-Reply-To: <473149@nixpkgs.nixlore.dev>
References: <473149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473149/commits/f0017d0875686d415b998468ac58f952fd6e059b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 79591926321ae20892c52ecfaa4dd42360ae27ef)
---
 pkgs/by-name/lx/lx-music-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lx/lx-music-desktop/package.nix b/pkgs/by-name/lx/lx-music-desktop/package.nix
index a6539793f2b2..6dfb17d1c8e2 100644
--- a/pkgs/by-name/lx/lx-music-desktop/package.nix
+++ b/pkgs/by-name/lx/lx-music-desktop/package.nix
@@ -80,9 +80,9 @@ buildNpmPackage rec {
 
   postFixup = ''
     makeWrapper ${lib.getExe electron} $out/bin/lx-music-desktop \
-        --add-flags $out/opt/lx-music-desktop/resources/app.asar \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
-        --add-flags ${lib.escapeShellArg commandLineArgs}
+      --add-flags $out/opt/lx-music-desktop/resources/app.asar \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --add-flags ${lib.escapeShellArg commandLineArgs}
   '';
 
   meta = {
