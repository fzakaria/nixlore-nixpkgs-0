From: =?utf-8?q?C=C3=A9sar_Gonz=C3=A1lez_Gir=C3=B3n?= <ipog71@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] typo
Date: Tue, 16 Jun 2026 16:45:24 +0000
Message-ID: <532375.patch.b820911ef9c6@nixpkgs.nixlore.dev>
In-Reply-To: <532375@nixpkgs.nixlore.dev>
References: <532375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532375/commits/b820911ef9c648164b7d6b4b520bac3fb7af04d8
X-GitHub-Login: Gambled23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/swipe-card/package.nix              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/swipe-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/swipe-card/package.nix
index 75a818898916..1f1a01d846af 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/swipe-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/swipe-card/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/bramkragten/swipe-card";
     changelog = "https://github.com/bramkragten/swipe-card/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ gambled23 ];
+    maintainers = with lib.maintainers; [ Gambled23 ];
     platforms = lib.platforms.all;
   };
 })
