From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] figma-linux: fix icon locations
Date: Tue, 03 Feb 2026 21:50:25 +0000
Message-ID: <486699.patch.338277fe01cd@nixpkgs.nixlore.dev>
In-Reply-To: <486699@nixpkgs.nixlore.dev>
References: <486699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486699/commits/338277fe01cd5adce0a7c5bc75e7a471e0f26030
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://specifications.freedesktop.org/icon-theme/latest/#install_icons
---
 pkgs/by-name/fi/figma-linux/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/figma-linux/package.nix b/pkgs/by-name/fi/figma-linux/package.nix
index 7a8604b45c81..775b6475ef63 100644
--- a/pkgs/by-name/fi/figma-linux/package.nix
+++ b/pkgs/by-name/fi/figma-linux/package.nix
@@ -59,7 +59,7 @@ buildNpmPackage (finalAttrs: {
       basename="$(basename "$icon")"
       size="''${basename%.png}"
 
-      install -Dm444 "$icon" -T "$out/share/icons/hicolor/$size/figma-linux.png"
+      install -Dm444 "$icon" -T "$out/share/icons/hicolor/$size/apps/figma-linux.png"
     done
 
     cp -r dist $out/share/figma-linux/resources/app
