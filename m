From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sportstracker: move icon to spec-compliant location
Date: Mon, 02 Mar 2026 10:56:40 +0000
Message-ID: <495789.patch.a0de9488a152@nixpkgs.nixlore.dev>
In-Reply-To: <495789@nixpkgs.nixlore.dev>
References: <495789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495789/commits/a0de9488a152cf7dba4d59ba9bf21842eada9e62
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sportstracker/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/sportstracker/package.nix b/pkgs/by-name/sp/sportstracker/package.nix
index 5fd76f47c3c5..4c8a60fc4fce 100644
--- a/pkgs/by-name/sp/sportstracker/package.nix
+++ b/pkgs/by-name/sp/sportstracker/package.nix
@@ -59,7 +59,7 @@ maven.buildMavenPackage rec {
     install -Dm644 sportstracker/target/sportstracker-*.jar $out/share/sportstracker/sportstracker.jar
     install -Dm644 sportstracker/target/lib/*.jar -t $out/share/sportstracker/lib
     install -Dm644 sportstracker/docs/* -t $out/share/doc/sportstracker
-    install -Dm644 st-packager/icons/linux/SportsTracker.png -t $out/share/pixmaps
+    install -Dm644 st-packager/icons/linux/SportsTracker.png -t $out/share/icons/hicolor/128x128/apps
 
     runHook postInstall
   '';
