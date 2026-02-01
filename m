From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbitcointrader: move icon to spec-compliant location
Date: Sun, 01 Feb 2026 07:01:08 +0000
Message-ID: <485855.patch.ae8ae1852838@nixpkgs.nixlore.dev>
In-Reply-To: <485855@nixpkgs.nixlore.dev>
References: <485855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485855/commits/ae8ae18528384a34532b1fc308f739f2cd98cb94
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/qtbitcointrader/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/qtbitcointrader/default.nix b/pkgs/applications/misc/qtbitcointrader/default.nix
index 7130e5e34e93..b53d92b2a4c6 100644
--- a/pkgs/applications/misc/qtbitcointrader/default.nix
+++ b/pkgs/applications/misc/qtbitcointrader/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttr: {
     qmake $qmakeFlags \
       PREFIX=$out \
       DESKTOPDIR=$out/share/applications \
-      ICONDIR=$out/share/pixmaps \
+      ICONDIR=$out/share/icons/hicolor/1024x1024/apps \
       QtBitcoinTrader_Desktop.pro
 
     runHook postConfigure
