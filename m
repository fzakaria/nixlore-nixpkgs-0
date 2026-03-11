From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edhm-ui: move icon to spec-compliant location
Date: Wed, 11 Mar 2026 18:23:05 +0000
Message-ID: <498980.patch.4a9dc8375548@nixpkgs.nixlore.dev>
In-Reply-To: <498980@nixpkgs.nixlore.dev>
References: <498980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498980/commits/4a9dc83755480c761a5ff979d68c88955e01e1ce
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edhm-ui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ed/edhm-ui/package.nix b/pkgs/by-name/ed/edhm-ui/package.nix
index 090fb0406867..6521f622abe3 100644
--- a/pkgs/by-name/ed/edhm-ui/package.nix
+++ b/pkgs/by-name/ed/edhm-ui/package.nix
@@ -104,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp libEGL.so $out/opt/edhm-ui/libEGL.so
 
     # Install icon
-    install -Dm644 $out/opt/edhm-ui/resources/images/icon.png $out/share/pixmaps/edhm-ui.png
+    install -Dm644 $out/opt/edhm-ui/resources/images/icon.png $out/share/icons/hicolor/256x256/apps/edhm-ui.png
 
     runHook postInstall
   '';
