From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] assaultcube: move icon to spec-compliant location
Date: Mon, 16 Feb 2026 00:19:43 +0000
Message-ID: <490874.patch.42e3ba377e16@nixpkgs.nixlore.dev>
In-Reply-To: <490874@nixpkgs.nixlore.dev>
References: <490874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490874/commits/42e3ba377e1649da1f3a16be83e463615bacafb7
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/assaultcube/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/assaultcube/package.nix b/pkgs/by-name/as/assaultcube/package.nix
index 5a4e9393f4ed..f0a7bd15e211 100644
--- a/pkgs/by-name/as/assaultcube/package.nix
+++ b/pkgs/by-name/as/assaultcube/package.nix
@@ -83,8 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     if (test -e source/src/ac_client) then
       cp source/src/ac_client $out/bin
       mkdir -p $out/share/applications
-      install -Dpm644 packages/misc/icon.png $out/share/icons/assaultcube.png
-      install -Dpm644 packages/misc/icon.png $out/share/pixmaps/assaultcube.png
+      install -Dpm644 packages/misc/icon.png $out/share/icons/hicolor/32x32/apps/assaultcube.png
 
       makeWrapper $out/bin/ac_client $out/bin/assaultcube \
         --chdir "$out/share/games/assaultcube" --add-flags "--home=\$HOME/.assaultcube/v1.2next --init"
