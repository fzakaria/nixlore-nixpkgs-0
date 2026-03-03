From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netlogo: move icon to spec-compliant location
Date: Tue, 03 Mar 2026 22:52:25 +0000
Message-ID: <496371.patch.75d73c414634@nixpkgs.nixlore.dev>
In-Reply-To: <496371@nixpkgs.nixlore.dev>
References: <496371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496371/commits/75d73c414634606fe8a2c076924485a691cb90e7
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netlogo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/netlogo/package.nix b/pkgs/by-name/ne/netlogo/package.nix
index 168ad2a917af..1aae1f9b8288 100644
--- a/pkgs/by-name/ne/netlogo/package.nix
+++ b/pkgs/by-name/ne/netlogo/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper ${jre}/bin/java $out/bin/netlogo \
       --chdir $out/opt/netlogo \
       --add-flags "-jar netlogo-${finalAttrs.version}.jar"
-    install -Dm644 ${desktopicon} $out/share/pixmaps/netlogo.png
+    install -Dm644 ${desktopicon} $out/share/icons/hicolor/256x256/apps/netlogo.png
 
     runHook postInstall
   '';
