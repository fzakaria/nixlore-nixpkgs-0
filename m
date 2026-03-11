From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cubelify: move icon to spec-compliant location
Date: Wed, 11 Mar 2026 18:19:59 +0000
Message-ID: <498979.patch.c87f0c938297@nixpkgs.nixlore.dev>
In-Reply-To: <498979@nixpkgs.nixlore.dev>
References: <498979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498979/commits/c87f0c9382972776d087866bef66df58a66f226d
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cubelify/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/cubelify/package.nix b/pkgs/by-name/cu/cubelify/package.nix
index 168245ba8d9d..b779a2511f94 100644
--- a/pkgs/by-name/cu/cubelify/package.nix
+++ b/pkgs/by-name/cu/cubelify/package.nix
@@ -23,7 +23,7 @@ appimageTools.wrapType2 rec {
       wrapProgram $out/bin/cubelify \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
       install -Dm444 ${contents}/cubelify-overlay.desktop -t $out/share/applications/
-      install -Dm444 ${contents}/cubelify-overlay.png -t $out/share/pixmaps/
+      install -Dm444 ${contents}/cubelify-overlay.png -t $out/share/icons
       substituteInPlace $out/share/applications/cubelify-overlay.desktop \
         --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=cubelify' \
     '';
