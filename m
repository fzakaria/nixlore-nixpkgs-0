From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tome4: install icon into hicolor apps directory
Date: Fri, 27 Nov 2026 14:40:55 +0000
Message-ID: <594205.patch.d08da08c1b9b@nixpkgs.nixlore.dev>
In-Reply-To: <594205@nixpkgs.nixlore.dev>
References: <594205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594205/commits/d08da08c1b9b6e290d0eef162e0ea431ed5273c7
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/to/tome4/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/tome4/package.nix b/pkgs/by-name/to/tome4/package.nix
index dc9bcbb38ecd..ff56756a3d75 100644
--- a/pkgs/by-name/to/tome4/package.nix
+++ b/pkgs/by-name/to/tome4/package.nix
@@ -121,7 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # the release tarball ships the engine as a zip archive
     unzip -p game/engines/te4-${finalAttrs.version}.teae data/gfx/te4-icon.png > te4-icon.png
-    install -Dm644 te4-icon.png -t $out/share/icons/hicolor/64x64
+    install -Dm644 te4-icon.png -t $out/share/icons/hicolor/64x64/apps
 
     install -Dm644 -t $out/share/doc/tome4 CONTRIBUTING COPYING COPYING-MEDIA CREDITS
 
