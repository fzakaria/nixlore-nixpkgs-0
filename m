From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] projectlibre: move icon to spec-compliant location
Date: Wed, 04 Mar 2026 00:16:22 +0000
Message-ID: <496397.patch.4f49d649bb92@nixpkgs.nixlore.dev>
In-Reply-To: <496397@nixpkgs.nixlore.dev>
References: <496397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496397/commits/4f49d649bb9252a19bec539a600097dca894ab3c
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/projectlibre/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/projectlibre/package.nix b/pkgs/by-name/pr/projectlibre/package.nix
index 960bf5faab2c..607e27248e85 100644
--- a/pkgs/by-name/pr/projectlibre/package.nix
+++ b/pkgs/by-name/pr/projectlibre/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp -R license $out/share/doc/projectlibre
     cp -R resources/samples/* $out/share/projectlibre/samples
     install -Dm644 resources/projectlibre.desktop -t $out/share/applications
-    install -Dm644 resources/projectlibre.png -t $out/share/pixmaps
+    install -Dm644 resources/projectlibre.png -t $out/share/icons/hicolor/128x128/apps
     install -Dm755 resources/projectlibre -t $out/bin
     popd
 
