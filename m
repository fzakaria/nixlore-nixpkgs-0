From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srb2kart: move icon to spec-compliant location
Date: Mon, 02 Mar 2026 11:36:52 +0000
Message-ID: <495803.patch.ce925c3836be@nixpkgs.nixlore.dev>
In-Reply-To: <495803@nixpkgs.nixlore.dev>
References: <495803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495803/commits/ce925c3836beafd050c0ba5fe20238e097e06706
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srb2kart/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/sr/srb2kart/package.nix b/pkgs/by-name/sr/srb2kart/package.nix
index db9a64591472..49ff69277b4d 100644
--- a/pkgs/by-name/sr/srb2kart/package.nix
+++ b/pkgs/by-name/sr/srb2kart/package.nix
@@ -81,8 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    install -Dm644 ../srb2.png $out/share/pixmaps/srb2kart.png
-    install -Dm644 ../srb2.png $out/share/icons/srb2kart.png
+    install -Dm644 ../srb2.png $out/share/icons/hicolor/256x256/apps/srb2kart.png
     install -Dm755 bin/srb2kart $out/bin/srb2kart
 
     wrapProgram $out/bin/srb2kart \
