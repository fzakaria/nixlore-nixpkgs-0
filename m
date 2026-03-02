From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liberation-circuit: move icon to spec-compliant location
Date: Mon, 02 Mar 2026 11:19:42 +0000
Message-ID: <495797.patch.d56cba4cf122@nixpkgs.nixlore.dev>
In-Reply-To: <495797@nixpkgs.nixlore.dev>
References: <495797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495797/commits/d56cba4cf122106cd553577c03c96c5ce6f73afa
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liberation-circuit/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/liberation-circuit/package.nix b/pkgs/by-name/li/liberation-circuit/package.nix
index 356fbb3c5d60..285cf2b2dd1c 100644
--- a/pkgs/by-name/li/liberation-circuit/package.nix
+++ b/pkgs/by-name/li/liberation-circuit/package.nix
@@ -39,7 +39,9 @@ stdenv.mkDerivation {
 
     install -D linux-packaging/liberation-circuit.desktop $out/share/applications/liberation-circuit.desktop
     install -D linux-packaging/liberation-circuit.appdata.xml $out/share/metainfo/liberation-circuit.appdata.xml
-    install -D linux-packaging/icon-256px.png $out/share/pixmaps/liberation-circuit.png
+    install -D linux-packaging/icon-16px.png $out/share/icons/hicolor/16x16/apps/liberation-circuit.png
+    install -D linux-packaging/icon-32px.png $out/share/icons/hicolor/32x32/apps/liberation-circuit.png
+    install -D linux-packaging/icon-256px.png $out/share/icons/hicolor/256x256/apps/liberation-circuit.png
 
     runHook postInstall
   '';
